From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add udev rules
Date: Tue, 23 Aug 2022 14:29:44 +0000
Message-ID: <188025.rc952704306@nixpkgs.nixlore.dev>
In-Reply-To: <188025.rc952702249@nixpkgs.nixlore.dev>
References: <188025@nixpkgs.nixlore.dev> <188025.rc952702249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188025#discussion_r952704306
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
> @@ -70,6 +70,13 @@ gcc11Stdenv.mkDerivation {
>      ++ lib.optional alsaSupport alsa-lib
>      ++ lib.optional waylandSupport wayland;
>  
> +  postInstall = ''
> +    # Taken from https://wiki.rpcs3.net/index.php?title=Help:Controller_Configuration
> +    install -D 99-ds3-controllers.rules $out/etc/udev/rules.d/99-ds3-controllers.rules
> +    install -D 99-ds4-controllers.rules $out/etc/udev/rules.d/99-ds4-controllers.rules
> +    install -D 99-dualsense-controllers.rules $out/etc/udev/rules.d/99-dualsense-controllers.rules

I copied it from Dolphin.
