From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Wed, 16 Feb 2022 11:45:02 +0000
Message-ID: <160152.rc807849627@nixpkgs.nixlore.dev>
In-Reply-To: <160152.patch.a67172ebf667@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev> <160152.patch.a67172ebf667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#discussion_r807849627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/volk/default.nix b/pkgs/development/libraries/volk/default.nix
> @@ -5,12 +5,19 @@
> [...]
>    pname = "volk";
>    version = "2.5.0";
>  
> +  patches = lib.optional (stdenv.isDarwin && stdenv.isAarch64) [(fetchpatch {
> +    url = "https://raw.githubusercontent.com/macports/macports-ports/e83a55ef196d4283be438c052295b2fc44f3df5b/science/volk/files/patch-cpu_features-add-support-for-ARM64.diff";
> +    sha256 = "sha256-MNUntVvKZC4zuQsxGQCItaUaaQ1d31re2qjyPFbySmI=";
> +    extraPrefix = "";
> +  })];

```suggestion
  patches = [
    (fetchpatch {
      url = "https://raw.githubusercontent.com/macports/macports-ports/e83a55ef196d4283be438c052295b2fc44f3df5b/science/volk/files/patch-cpu_features-add-support-for-ARM64.diff";
      sha256 = "sha256-MNUntVvKZC4zuQsxGQCItaUaaQ1d31re2qjyPFbySmI=";
      extraPrefix = "";
    })
  ];
```
We want to prevent bit rot and patches goes after src.
