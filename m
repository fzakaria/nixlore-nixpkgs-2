From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Thu, 26 Oct 2023 10:25:45 +0000
Message-ID: <257400.rc1372938427@nixpkgs.nixlore.dev>
In-Reply-To: <257400.patch.142e1406017b@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev> <257400.patch.142e1406017b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#discussion_r1372938427
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-screen-recorder/default.nix b/pkgs/desktops/deepin/apps/deepin-screen-recorder/default.nix
> @@ -24,25 +24,22 @@
> [...]
>  
>    postPatch = ''
> -    substituteInPlace screen_shot_recorder.pro deepin-screen-recorder.desktop \
> -      src/{src.pro,pin_screenshots/pin_screenshots.pro} \
> -      src/dde-dock-plugins/{shotstart/shotstart.pro,recordtime/recordtime.pro} \
> -      assets/com.deepin.Screenshot.service \
> -     --replace "/usr" "$out"
> +    find . -type f -regex ".*\\.\\(pro\\|service\\|desktop\\)" -exec sed -i -e "s|/usr/|$out/|g" {} \;

```suggestion
    (
      shopt -s globstar
      substituteInPlace **/*.pro **/*.service **/*.desktop \
        --replace "/usr/" "$out"
    )
```
