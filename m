From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: honor systemdSupport
Date: Sun, 20 Feb 2022 20:32:05 +0000
Message-ID: <160979.rc810680584@nixpkgs.nixlore.dev>
In-Reply-To: <160979.rc810605277@nixpkgs.nixlore.dev>
References: <160979@nixpkgs.nixlore.dev> <160979.rc810605277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160979#discussion_r810680584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -189,8 +195,10 @@ stdenv.mkDerivation rec {
>      "-DUSE_APPLE_ICU=OFF"
>      "-DUSE_OPENGL_OR_ES=OFF"
>      "-DUSE_SYSTEM_MALLOC=ON"
> -  ] ++ lib.optionals (!stdenv.isLinux) [
> +  ] ++ lib.optionals (!systemdSupport) [
>      "-DUSE_SYSTEMD=OFF"
> +  ] ++ lib.optionals (!dbusSupport) [
> +    "-DDBUS_PROXY_EXECUTABLE=true"    # webkitgtk has a false bubblewrap->dbus dependency; this fixes it

Thank you for the review.  I will need to investigate more closely to figure out how to explain to webkitgtk that if it is built without dbus support, it has no need for a dbus-proxy.  Apparently it does not know this.

In the meantime, I have revised this patch to deal only with systemdSupport.  I will submit dbusSupport as a separate patch.
