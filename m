From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.mumble: fix build
Date: Tue, 08 Nov 2022 20:17:28 +0000
Message-ID: <200229.rc1017074973@nixpkgs.nixlore.dev>
In-Reply-To: <200229.patch.379fc293524c@nixpkgs.nixlore.dev>
References: <200229@nixpkgs.nixlore.dev> <200229.patch.379fc293524c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200229#discussion_r1017074973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -108,6 +108,17 @@ let
> [...]
> +      # fixes 'static assertion failed: static_assert(sizeof(CCameraAngles) == 0x408, "");'
> +      # when compiling pkgsi686Linux.mumble, which is a dependency of x64 mumble_overlay
> +      # https://github.com/mumble-voip/mumble/pull/5850
> +      # Remove with next version update
> +      (fetchpatch {
> +        url = "https://github.com/mumble-voip/mumble/commit/13c051b36b387356815cff5d685bc628b74ba136.patch";
> +        hash = "sha256-S97UgvZXNGEJPM9yYbacHhIZEqqXiVf2MroZxWjZRBI=";
> +      })

```
building '/nix/store/5508mgiigpyjvmlf3dqbf33c1aa4b0c6-13c051b36b387356815cff5d685bc628b74ba136.patch.drv'...

trying https://github.com/mumble-voip/mumble/commit/13c051b36b387356815cff5d685bc628b74ba136.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   890  100   890    0     0   3231      0 --:--:-- --:--:-- --:--:--  3236
error: hash mismatch in fixed-output derivation '/nix/store/5508mgiigpyjvmlf3dqbf33c1aa4b0c6-13c051b36b387356815cff5d685bc628b74ba136.patch.drv':
         specified: sha256-S97UgvZXNGEJPM9yYbacHhIZEqqXiVf2MroZxWjZRBI=
            got:    sha256-Rq8fb6NFd4DCNWm6OOMYIP7tBllufmQcB5CSxPU4qqg=
error: 1 dependencies of derivation '/nix/store/w2fplj51sbjqg7gw8kg88fxdwacgf18r-mumble-1.4.287.drv' failed to build
```

:thinking:
