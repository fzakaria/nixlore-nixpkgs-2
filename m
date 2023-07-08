From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix embedart with imagick 7.1.1-12
Date: Sat, 08 Jul 2023 22:27:49 +0000
Message-ID: <241718.rc1257381305@nixpkgs.nixlore.dev>
In-Reply-To: <241718.patch.d0a98a0fc2a9@nixpkgs.nixlore.dev>
References: <241718@nixpkgs.nixlore.dev> <241718.patch.d0a98a0fc2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241718#discussion_r1257381305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -26,18 +27,34 @@ lib.makeExtensible (self: {
> [...]
> +      (fetchpatch {
> +        # Fix unidecode>=1.3.5 compat
> +        url = "https://github.com/beetbox/beets/commit/5ae1e0f3c8d3a450cb39f7933aa49bb78c2bc0d9.patch";
> +        hash = "sha256-gqkrE+U1j3tt1qPRJufTGS/GftaSw/gweXunO/mCVG8=";
> +      })
> +      # Fix embedart with ImageMagick 7.1.1-12
> +      # https://github.com/beetbox/beets/pull/4839
> +      ./patches/fix-embedart-imagick-7.1.1-12.patch

Why are we not fetching the patch?

```suggestion
      ./fix-embedart-imagick-7.1.1-12.patch
```
