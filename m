From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.allowAliases: add NIXPKGS_ALLOW_ALIASES to have an easy way to
Date: Thu, 17 Nov 2022 23:03:59 +0000
Message-ID: <201619.rc1025823519@nixpkgs.nixlore.dev>
In-Reply-To: <201619.patch.19fa46203349@nixpkgs.nixlore.dev>
References: <201619@nixpkgs.nixlore.dev> <201619.patch.19fa46203349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201619#discussion_r1025823519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -61,7 +61,14 @@ let
> [...]
> +      default =
> +        let
> +          envVar = builtins.getEnv "NIXPKGS_ALLOW_ALIASES";
> +        in
> +        if envVar != ""
> +        then envVar != "0"
> +        else true;
> +      defaultText = literalMD ''`true` unless `getEnv "NIXPKGS_ALLOW_ALIASES" == "0"`'';

IMO we should use some library function which accepts 0, 1, true, false, TRUE, True, FALSE and False just to make it easy for everyone.
