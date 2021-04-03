From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 03 Apr 2021 02:22:30 +0000
Message-ID: <113244.rc606597759@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ab2c09a8a20b@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ab2c09a8a20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606597759
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -0,0 +1,222 @@
> [...]
> +  lib.mkIf (cfg.enable && elem "builds" cfg.services) {
> +    users = {
> +      users = {
> +        "${user}" = {
> +          group = user;
> +          extraGroups = if cfg.builds.enableWorker then [ "docker" ] else [ ];
> +          description = "builds.sr.ht user";
> +        };

```suggestion
        "${user}" = {
          isSystemUser = true;
          group = user;
          extraGroups = if cfg.builds.enableWorker then [ "docker" ] else [ ];
          description = "builds.sr.ht user";
        };
```

https://github.com/NixOS/nixpkgs/pull/115332
