From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Wed, 05 Jan 2022 16:53:06 +0000
Message-ID: <151357.rc778979437@nixpkgs.nixlore.dev>
In-Reply-To: <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev> <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#discussion_r778979437
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix
> @@ -32,10 +28,11 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = with lib; {
>      homepage = "http://www.alsa-project.org/";
>      description = "Soundcard firmwares from the alsa project";
> -    license = lib.licenses.gpl2Plus;
> -    platforms = lib.platforms.linux;
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.l-as ];

```suggestion
    maintainers = with maintainers; [ l-as ];
    platforms = platforms.linux;
```
