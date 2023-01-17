From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: remove GTK_IM_MODULE_FILE prefix and add glib to buildInputs to fix input-method not works
Date: Tue, 17 Jan 2023 06:51:29 +0000
Message-ID: <211190.rc1071800729@nixpkgs.nixlore.dev>
In-Reply-To: <211190.patch.2f994a85e102@nixpkgs.nixlore.dev>
References: <211190@nixpkgs.nixlore.dev> <211190.patch.2f994a85e102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211190#discussion_r1071800729
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -74,8 +75,7 @@ stdenv.mkDerivation {
>        --replace "/opt/QQ/qq" "$out/bin/qq" \
>        --replace "/usr/share" "$out/share"
>      makeWrapper $out/opt/QQ/qq $out/bin/qq \
> -      --argv0 "qq" \
> -      --prefix GTK_IM_MODULE_FILE : "/run/current-system/sw/etc/gtk-3.0/immodules.cache"
> +      --argv0 "qq"

Can we remove the `makeWrapper` and just link it now?
