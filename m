From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: add desktop item
Date: Mon, 09 Aug 2021 09:24:25 +0000
Message-ID: <111042.rc685039254@nixpkgs.nixlore.dev>
In-Reply-To: <111042.patch.540b8ee6dc64@nixpkgs.nixlore.dev>
References: <111042@nixpkgs.nixlore.dev> <111042.patch.540b8ee6dc64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111042#discussion_r685039254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -87,6 +101,20 @@ with lib; stdenv.mkDerivation rec {
> [...]
> +
> +    # Extract pngs from the Apple icon image and create
> +    # the missing ones from the 1024x1024 image.
> +    icns2png --extract icon.icns
> +    for size in 16 24 32 48 64 128 256 512 1024; do
> +      mkdir -pv $out/share/icons/hicolor/"$size"x"$size"/apps
> +      if [ ! -e icon_"$size"x"$size"x32.png ]
> +      then

```suggestion
      if [ ! -e icon_"$size"x"$size"x32.png ]; then
```
