From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.thermald.configFile option always ignored due to --adaptive flag
Date: Tue, 15 Nov 2022 23:13:18 +0000
Message-ID: <201402.c1315995110@nixpkgs.nixlore.dev>
In-Reply-To: <201402@nixpkgs.nixlore.dev>
References: <201402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201402#issuecomment-1315995110
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I was more knowledgeable and knew how to make a testing environment I could submit a pull request, but in the meantime for people who get here, to circumvent this, I have in my configuration file:
```nix
  services.thermald = {
    debug = false;
    enable = true;
    configFile = ./configFiles/thermal-conf.xml; #(https://github.com/linux-surface/linux-surface/blob/master/contrib/thermald/thermal-conf.xml)
  };
  systemd.services.thermald.serviceConfig.ExecStart = let # running with --adaptive ignores the config file. (issue https://github.com/NixOS/nixpkgs/issues/201402)
    cfg = config.services.thermald;
  in lib.mkForce ''
          ${cfg.package}/sbin/thermald \
            --no-daemon \
            --config-file ${location}/hosts/surface/configFiles/thermal-conf.xml \
        '';
```

with the path to your config file
