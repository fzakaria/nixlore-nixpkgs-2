From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-gc: Execute nix-collect-garbage directly
Date: Thu, 02 Jun 2022 10:15:25 +0000
Message-ID: <174389.rc887795556@nixpkgs.nixlore.dev>
In-Reply-To: <174389.patch.6eb8ac5e783c@nixpkgs.nixlore.dev>
References: <174389@nixpkgs.nixlore.dev> <174389.patch.6eb8ac5e783c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174389#discussion_r887795556
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -90,7 +90,7 @@ in
>  
>      systemd.services.nix-gc = lib.mkIf config.nix.enable {
>        description = "Nix Garbage Collector";
> -      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
> +      serviceConfig.ExecStart = "${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";

nix-collect-garbage(1) has trivial flags so I see no danger here (yet), but this is another example of service arguments exposed to users without telling them how/where their arguments are parsed eventually.

So assuming https://github.com/NixOS/nixpkgs/pull/175907 goes in, this hunk could be
```
serviceConfig.ExecStart = "${config.nix.package.out}/bin/nix-collect-garbage "
  + lib.strings.escapeSystemdArg cfg.options;
```
