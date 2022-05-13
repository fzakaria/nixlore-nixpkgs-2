From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 09:25:25 +0000
Message-ID: <172136.rc872182166@nixpkgs.nixlore.dev>
In-Reply-To: <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872182166
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -1,173 +1,51 @@
> [...]
> +
> +    real-drv = if lib.pathExists specific-drv
> +               then specific-drv
> +               else ./generic.nix;
> +
> +    compareVersions = v1: v2:
> +      let f = v: map lib.toInt (lib.versions.splitVersion v.version);
> +      in lib.compareLists lib.compare (f v1) (f v2) > 0;

@SuperSandro2000 meant https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.strings.versionAtLeast and https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.strings.versionOlder
