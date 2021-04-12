From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: fix rpath, simplify dependencies
Date: Mon, 12 Apr 2021 14:36:42 +0000
Message-ID: <119229.rc611686845@nixpkgs.nixlore.dev>
In-Reply-To: <119229.patch.1c5fc741b716@nixpkgs.nixlore.dev>
References: <119229@nixpkgs.nixlore.dev> <119229.patch.1c5fc741b716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119229#discussion_r611686845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
> @@ -34,31 +31,34 @@ stdenv.mkDerivation rec {
> [...]
> -    libsecret
>    ];
>  
> +  postFixup = ''
> +    for file in \
> +      "$out/lib/lv2/vitalium.lv2/vitalium.so" \
> +      "$out/lib/vst/vitalium.so" \
> +      "$out/lib/vst3/vitalium.vst3/Contents/x86_64-linux/vitalium.so"

```suggestion
      $out/lib/lv2/vitalium.lv2/vitalium.so \
      $out/lib/vst/vitalium.so \
      $out/lib/vst3/vitalium.vst3/Contents/x86_64-linux/vitalium.so
```
