From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Wed, 30 Jun 2021 00:34:07 +0000
Message-ID: <128440.rc661050097@nixpkgs.nixlore.dev>
In-Reply-To: <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r661050097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +in stdenv.mkDerivation {
> +  name = "ricochet-refresh-${version}";
> +
> +  # nix by default strips binaries (to save space?) but there is
> +  # an outstanding issue where this breaks if rpath is set to a longer value
> +  # using patchelf prior
> +  # see: https://github.com/NixOS/patchelf/issues/10

```suggestion
  # stripping breaks if rpath is set to a longer value using patchelf prior
  # see: https://github.com/NixOS/patchelf/issues/10
```
There is no reason you do not want to have an unstripped binary in a production system.
