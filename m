From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd-dispatcher: add rules option
Date: Sat, 04 Mar 2023 02:01:22 +0000
Message-ID: <218633.c1454333985@nixpkgs.nixlore.dev>
In-Reply-To: <218633@nixpkgs.nixlore.dev>
References: <218633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218633#issuecomment-1454333985
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works on my machine.

I'm not really a fan of the mutable state directory which is mangled on startup though. It feels like it might do the wrong thing more often than not since a lot of things are symlinks to the nix store on NixOS. Are there any obvious cases for which imperatively managing the script directory is useful? Otherwise I'd strongly prefer just going with a script directory in the nix store, i.e. something like
```
serviceConfig.ExecStart = let
  scriptDir = pkgs.symlinkJoin {
    name = "networkd-dispatcher-script-dir";
    paths = lib.mapAttrsToList (name: cfg:
      pkgs.writeTextFile {
        inherit name;
        text = cfg.script;
        destination = "/${cfg.state}.d/${name}";
        executable = true;
      }) cfg.rules;
  };
in [
  ""
  "${pkgs.networkd-dispatcher}/bin/networkd-dispatcher -v --script-dir ${scriptDir} $networkd_dispatcher_args"
];
```

One could also have mutually exclusive `rules` and `scriptDir` options. So if the user requires a mutable script directory, they can have one, but they have to manage it themselves and the rules are not used.
