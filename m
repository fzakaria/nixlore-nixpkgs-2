From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 12:34:18 +0000
Message-ID: <172136.rc872350702@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc872182166@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc872182166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872350702
X-GitHub-Login: herberteuler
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

Switched to using `versionAtLeast`.
