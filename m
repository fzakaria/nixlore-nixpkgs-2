From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Tue, 24 May 2022 17:39:36 +0000
Message-ID: <167234.rc880787411@nixpkgs.nixlore.dev>
In-Reply-To: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r880787411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,16 +1,56 @@
> [...]
> +    sha256 = "sha256-j5wRnu9cDiLXDEiXtT6EfpsNjJRBgzKfl89OuIYAdm0=";
> +  };
> +
> +  patches = [
> +    # fix for running tests with a temporary home - remove next release
> +    # https://gramps-project.org/bugs/view.php?id=12577
> +    (fetchpatch {
> +      url = "https://github.com/gramps-project/gramps/pull/1347.patch";

```suggestion
      url = "https://github.com/gramps-project/gramps/commit/1e95d8a6b5193d655d8caec1e6ab13628ad123db.patch";
```
so we don't need to check if that PR is open or merged.
