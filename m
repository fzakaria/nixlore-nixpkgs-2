From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Thu, 07 Mar 2024 20:42:24 +0000
Message-ID: <260962.rc1516795133@nixpkgs.nixlore.dev>
In-Reply-To: <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1516795133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,205 @@
> [...]
> +          "file:${pkgs.inadyn}/share/doc/inadyn/README.md"
> +        ];
> +        requires = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        startAt = cfg.interval;
> +        serviceConfig = {
> +          Type = "oneshot";
> +          ExecStart = ''${pkgs.inadyn}/bin/inadyn -f ''${CREDENTIALS_DIRECTORY}/config --cache-dir /var/cache/inadyn -1 --foreground -l debug'';

```suggestion
          ExecStart = ''${lib.getExe cfg.package} -f ''${CREDENTIALS_DIRECTORY}/config --cache-dir ${CACHE_DIRECTORY}/inadyn -1 --foreground -l debug'';
```
we should probably add a package option and use it like this.

Also using $CACHE_DIRECTORY is more correct here
