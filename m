From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fix several NixOS errors in Hydra evaluation
Date: Wed, 22 Sep 2021 12:25:17 +0000
Message-ID: <138918.rc713886768@nixpkgs.nixlore.dev>
In-Reply-To: <138918.patch.b53a5b91b98d@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev> <138918.patch.b53a5b91b98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918#discussion_r713886768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
> @@ -141,8 +141,15 @@ in
> [...]
> +
> +      security.wrappers = lib.mkIf cfg.setuidWrapper.enable {
> +        atop =
> +          { setuid = true;
> +            owner = "root";
> +            group = "root";
> +            source = "${atop}/bin/atop";
> +          };

```suggestion
        atop = {
          setuid = true;
          owner = "root";
          group = "root";
          source = "${atop}/bin/atop";
        };
```
