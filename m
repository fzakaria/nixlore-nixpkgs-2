From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: make dbus, openssl, and notifications each optional
Date: Sun, 06 Mar 2022 08:27:49 +0000
Message-ID: <160956.rc820198513@nixpkgs.nixlore.dev>
In-Reply-To: <160956.rc820182674@nixpkgs.nixlore.dev>
References: <160956@nixpkgs.nixlore.dev> <160956.rc820182674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160956#discussion_r820198513
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
> @@ -3,8 +3,9 @@
> [...]
>  , fetchFromGitHub
>  , pkg-config
> -, dbus
> -, openssl
> +, dbusSupport ? stdenv.isLinux, dbus
> +, rustlsPreferredToOpenssl ? !stdenv.isLinux, openssl
> +, desktopNotificationsSupport ? stdenv.isLinux
>  , Foundation

Done.  Also squashed and added a comment explaining that `useOpenSSL=false` does not disable TLS
