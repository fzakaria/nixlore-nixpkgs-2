From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 14:59:28 +0000
Message-ID: <107798.c751739497@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#issuecomment-751739497
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. I don't see it in the manual... It is fairly straightforward, though. If `pkgs.consul` has `$out/lib/systemd/system/*.service` then these will be included in the resulting system if you specify `systemd.packages = [ pkgs.consul ];` You can then specify customization/overrides like so:
```
systemd.services.consul = {
  restartTriggers = settingsFiles;
  serviceConfig = {
    ExecStart = [ "" "${cfg.package}/bin/consul agent"
      + concatMapStrings (file: " -config-file=${file}") settingsFiles ];
    StateDirectory = "consul";
    ExecStop = mkIf cfg.leaveOnStop "${cfg.package}/bin/consul leave";
  };
};
```

The idea is to get as much upstream as possible:
- free review from upstream
- minimize customization in NixOS module in favor of PRs upstream
- easy to keep in sync with upstream unit
- other distros benefit
- etc...

As a simple example we want `StateDirectory = "consul";` so we should propose the addition of this in the upstream unit, instead of the NixOS module.
