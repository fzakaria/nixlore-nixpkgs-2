From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Mon, 10 Apr 2023 18:21:52 +0000
Message-ID: <225274.rc1161962077@nixpkgs.nixlore.dev>
In-Reply-To: <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161962077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +    paths =
> +      lib.optional (cfg.compat.enable && cfg.compat.dynamicLinker != null) cfg.compat.dynamicLinker
> +      ++
> +      cfg.extraPackages;
> +    pathsToLink =
> +      [ "/bin" "/lib" ]
> +      ++
> +      lib.optional pkgs.stdenv.is64bit "/lib64";

```suggestion
    paths = lib.optional (cfg.compat.enable && cfg.compat.dynamicLinker != null) cfg.compat.dynamicLinker
      ++ cfg.extraPackages;
    pathsToLink = [ "/bin" "/lib" ]
      ++ lib.optional pkgs.stdenv.is64bit "/lib64";
```
