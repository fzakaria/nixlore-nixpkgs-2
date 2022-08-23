From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add udev rules
Date: Tue, 23 Aug 2022 14:28:03 +0000
Message-ID: <188025.rc952702249@nixpkgs.nixlore.dev>
In-Reply-To: <188025.patch.b66cc6ba2414@nixpkgs.nixlore.dev>
References: <188025@nixpkgs.nixlore.dev> <188025.patch.b66cc6ba2414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188025#discussion_r952702249
X-GitHub-Login: vs49688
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

Should these be `$out/etc/udev/rules.d/` or `$out/lib/udev/rules.d/`? I'm actually not sure.
