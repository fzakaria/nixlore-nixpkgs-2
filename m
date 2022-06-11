From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Sat, 11 Jun 2022 22:13:39 +0000
Message-ID: <176066.rc895073017@nixpkgs.nixlore.dev>
In-Reply-To: <176066.patch.a86c78d0616a@nixpkgs.nixlore.dev>
References: <176066@nixpkgs.nixlore.dev> <176066.patch.a86c78d0616a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176066#discussion_r895073017
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -17,11 +18,11 @@ fetchzip {
>  
>    postFetch = ''
>      mkdir -p $out/share/fonts/
> -    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
> -    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +    cp --recursive $out/OTF $out/share/fonts/opentype

I'm not sure exactly why, but the resulting tree under nixpkgs is much bigger after the changes for 1.5.3 in this MR:

Are the directories outside of `/share/fonts/` really needed?

```
/nix/store/4qj2nbjzrr7nhf23gg9fcp6rb29sl93f-victor-mono-1.5.2
└── share
    └── fonts
        ├── opentype
        │   ├── VictorMono-BoldItalic.otf
        │   ├── VictorMono-BoldOblique.otf
        │   ├── VictorMono-Bold.otf
        │   ├── VictorMono-ExtraLightItalic.otf
        │   ├── VictorMono-ExtraLightOblique.otf
        │   ├── VictorMono-ExtraLight.otf
        │   ├── VictorMono-Italic.otf
        │   ├── VictorMono-LightItalic.otf
        │   ├── VictorMono-LightOblique.otf
        │   ├── VictorMono-Light.otf
        │   ├── VictorMono-MediumItalic.otf
        │   ├── VictorMono-MediumOblique.otf
        │   ├── VictorMono-Medium.otf
        │   ├── VictorMono-Oblique.otf
        │   ├── VictorMono-Regular.otf
        │   ├── VictorMono-SemiBoldItalic.otf
        │   ├── VictorMono-SemiBoldOblique.otf
        │   ├── VictorMono-SemiBold.otf
        │   ├── VictorMono-ThinItalic.otf
        │   ├── VictorMono-ThinOblique.otf
        │   └── VictorMono-Thin.otf
        └── truetype
            ├── VictorMono-BoldItalic.ttf
            ├── VictorMono-BoldOblique.ttf
            ├── VictorMono-Bold.ttf
            ├── VictorMono-ExtraLightItalic.ttf
            ├── VictorMono-ExtraLightOblique.ttf
            ├── VictorMono-ExtraLight.ttf
            ├── VictorMono-Italic.ttf
            ├── VictorMono-LightItalic.ttf
            ├── VictorMono-LightOblique.ttf
            ├── VictorMono-Light.ttf
            ├── VictorMono-MediumItalic.ttf
            ├── VictorMono-MediumOblique.ttf
            ├── VictorMono-Medium.ttf
            ├── VictorMono-Oblique.ttf
            ├── VictorMono-Regular.ttf
            ├── VictorMono-SemiBoldItalic.ttf
            ├── VictorMono-SemiBoldOblique.ttf
            ├── VictorMono-SemiBold.ttf
            ├── VictorMono-ThinItalic.ttf
            ├── VictorMono-ThinOblique.ttf
            └── VictorMono-Thin.ttf

4 directories, 42 files
```

vs

```
/nix/store/fcdivhrjbv8qbpd9w99ks9is1nd16hww-victor-mono-1.5.3
├── EOT
│   ├── VictorMono-Bold.eot
│   ├── VictorMono-BoldItalic.eot
│   ├── VictorMono-BoldOblique.eot
│   ├── VictorMono-ExtraLight.eot
│   ├── VictorMono-ExtraLightItalic.eot
│   ├── VictorMono-ExtraLightOblique.eot
│   ├── VictorMono-Italic.eot
│   ├── VictorMono-Light.eot
│   ├── VictorMono-LightItalic.eot
│   ├── VictorMono-LightOblique.eot
│   ├── VictorMono-Medium.eot
│   ├── VictorMono-MediumItalic.eot
│   ├── VictorMono-MediumOblique.eot
│   ├── VictorMono-Oblique.eot
│   ├── VictorMono-Regular.eot
│   ├── VictorMono-SemiBold.eot
│   ├── VictorMono-SemiBoldItalic.eot
│   ├── VictorMono-SemiBoldOblique.eot
│   ├── VictorMono-Thin.eot
│   ├── VictorMono-ThinItalic.eot
│   └── VictorMono-ThinOblique.eot
├── LICENSE.txt
├── OTF
│   ├── VictorMono-BoldItalic.otf
│   ├── VictorMono-BoldOblique.otf
│   ├── VictorMono-Bold.otf
│   ├── VictorMono-ExtraLightItalic.otf
│   ├── VictorMono-ExtraLightOblique.otf
│   ├── VictorMono-ExtraLight.otf
│   ├── VictorMono-Italic.otf
│   ├── VictorMono-LightItalic.otf
│   ├── VictorMono-LightOblique.otf
│   ├── VictorMono-Light.otf
│   ├── VictorMono-MediumItalic.otf
│   ├── VictorMono-MediumOblique.otf
│   ├── VictorMono-Medium.otf
│   ├── VictorMono-Oblique.otf
│   ├── VictorMono-Regular.otf
│   ├── VictorMono-SemiBoldItalic.otf
│   ├── VictorMono-SemiBoldOblique.otf
│   ├── VictorMono-SemiBold.otf
│   ├── VictorMono-ThinItalic.otf
│   ├── VictorMono-ThinOblique.otf
│   └── VictorMono-Thin.otf
├── share
│   └── fonts
│       ├── opentype
│       │   ├── VictorMono-BoldItalic.otf
│       │   ├── VictorMono-BoldOblique.otf
│       │   ├── VictorMono-Bold.otf
│       │   ├── VictorMono-ExtraLightItalic.otf
│       │   ├── VictorMono-ExtraLightOblique.otf
│       │   ├── VictorMono-ExtraLight.otf
│       │   ├── VictorMono-Italic.otf
│       │   ├── VictorMono-LightItalic.otf
│       │   ├── VictorMono-LightOblique.otf
│       │   ├── VictorMono-Light.otf
│       │   ├── VictorMono-MediumItalic.otf
│       │   ├── VictorMono-MediumOblique.otf
│       │   ├── VictorMono-Medium.otf
│       │   ├── VictorMono-Oblique.otf
│       │   ├── VictorMono-Regular.otf
│       │   ├── VictorMono-SemiBoldItalic.otf
│       │   ├── VictorMono-SemiBoldOblique.otf
│       │   ├── VictorMono-SemiBold.otf
│       │   ├── VictorMono-ThinItalic.otf
│       │   ├── VictorMono-ThinOblique.otf
│       │   └── VictorMono-Thin.otf
│       └── truetype
│           ├── VictorMono-BoldItalic.ttf
│           ├── VictorMono-BoldOblique.ttf
│           ├── VictorMono-Bold.ttf
│           ├── VictorMono-ExtraLightItalic.ttf
│           ├── VictorMono-ExtraLightOblique.ttf
│           ├── VictorMono-ExtraLight.ttf
│           ├── VictorMono-Italic.ttf
│           ├── VictorMono-LightItalic.ttf
│           ├── VictorMono-LightOblique.ttf
│           ├── VictorMono-Light.ttf
│           ├── VictorMono-MediumItalic.ttf
│           ├── VictorMono-MediumOblique.ttf
│           ├── VictorMono-Medium.ttf
│           ├── VictorMono-Oblique.ttf
│           ├── VictorMono-Regular.ttf
│           ├── VictorMono-SemiBoldItalic.ttf
│           ├── VictorMono-SemiBoldOblique.ttf
│           ├── VictorMono-SemiBold.ttf
│           ├── VictorMono-ThinItalic.ttf
│           ├── VictorMono-ThinOblique.ttf
│           └── VictorMono-Thin.ttf
├── TTF
│   ├── VictorMono-BoldItalic.ttf
│   ├── VictorMono-BoldOblique.ttf
│   ├── VictorMono-Bold.ttf
│   ├── VictorMono-ExtraLightItalic.ttf
│   ├── VictorMono-ExtraLightOblique.ttf
│   ├── VictorMono-ExtraLight.ttf
│   ├── VictorMono-Italic.ttf
│   ├── VictorMono-LightItalic.ttf
│   ├── VictorMono-LightOblique.ttf
│   ├── VictorMono-Light.ttf
│   ├── VictorMono-MediumItalic.ttf
│   ├── VictorMono-MediumOblique.ttf
│   ├── VictorMono-Medium.ttf
│   ├── VictorMono-Oblique.ttf
│   ├── VictorMono-Regular.ttf
│   ├── VictorMono-SemiBoldItalic.ttf
│   ├── VictorMono-SemiBoldOblique.ttf
│   ├── VictorMono-SemiBold.ttf
│   ├── VictorMono-ThinItalic.ttf
│   ├── VictorMono-ThinOblique.ttf
│   └── VictorMono-Thin.ttf
├── WOFF
│   ├── VictorMono-BoldItalic.woff
│   ├── VictorMono-BoldOblique.woff
│   ├── VictorMono-Bold.woff
│   ├── VictorMono-ExtraLightItalic.woff
│   ├── VictorMono-ExtraLightOblique.woff
│   ├── VictorMono-ExtraLight.woff
│   ├── VictorMono-Italic.woff
│   ├── VictorMono-LightItalic.woff
│   ├── VictorMono-LightOblique.woff
│   ├── VictorMono-Light.woff
│   ├── VictorMono-MediumItalic.woff
│   ├── VictorMono-MediumOblique.woff
│   ├── VictorMono-Medium.woff
│   ├── VictorMono-Oblique.woff
│   ├── VictorMono-Regular.woff
│   ├── VictorMono-SemiBoldItalic.woff
│   ├── VictorMono-SemiBoldOblique.woff
│   ├── VictorMono-SemiBold.woff
│   ├── VictorMono-ThinItalic.woff
│   ├── VictorMono-ThinOblique.woff
│   └── VictorMono-Thin.woff
└── WOFF2
    ├── VictorMono-BoldItalic.woff2
    ├── VictorMono-BoldOblique.woff2
    ├── VictorMono-Bold.woff2
    ├── VictorMono-ExtraLightItalic.woff2
    ├── VictorMono-ExtraLightOblique.woff2
    ├── VictorMono-ExtraLight.woff2
    ├── VictorMono-Italic.woff2
    ├── VictorMono-LightItalic.woff2
    ├── VictorMono-LightOblique.woff2
    ├── VictorMono-Light.woff2
    ├── VictorMono-MediumItalic.woff2
    ├── VictorMono-MediumOblique.woff2
    ├── VictorMono-Medium.woff2
    ├── VictorMono-Oblique.woff2
    ├── VictorMono-Regular.woff2
    ├── VictorMono-SemiBoldItalic.woff2
    ├── VictorMono-SemiBoldOblique.woff2
    ├── VictorMono-SemiBold.woff2
    ├── VictorMono-ThinItalic.woff2
    ├── VictorMono-ThinOblique.woff2
    └── VictorMono-Thin.woff2

9 directories, 148 files
```
