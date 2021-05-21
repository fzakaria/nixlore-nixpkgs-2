From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppsspp: fix build against ffmpeg 4.4
Date: Fri, 21 May 2021 19:23:43 +0000
Message-ID: <123843.rc637171110@nixpkgs.nixlore.dev>
In-Reply-To: <123843.patch.89cbb28f64b3@nixpkgs.nixlore.dev>
References: <123843@nixpkgs.nixlore.dev> <123843.patch.89cbb28f64b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123843#discussion_r637171110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -26,6 +27,14 @@ mkDerivation rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix_ffmpeg_4.4.patch"; # to be removed with next release
> +      url = "https://patch-diff.githubusercontent.com/raw/hrydgard/ppsspp/pull/14176.patch";
> +      sha256 = "sha256-ecDoOydaLfL6+eFpahcO1TnRl866mZZVHlr6Qrib1mo=";
> +    })
> +  ];

```suggestion
     # fix compability with ffmpeg 4.4, remove on next release after 1.11
    (fetchpatch {
      name = "fix_ffmpeg_4.4.patch";
      url = "https://patch-diff.githubusercontent.com/raw/hrydgard/ppsspp/pull/14176.patch";
      sha256 = "sha256-ecDoOydaLfL6+eFpahcO1TnRl866mZZVHlr6Qrib1mo=";
    })
  ];
```
