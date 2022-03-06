From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny: make dbus, openssl, and notifications each optional
Date: Sun, 06 Mar 2022 08:20:34 +0000
Message-ID: <160956.rc820197665@nixpkgs.nixlore.dev>
In-Reply-To: <160956.rc820182420@nixpkgs.nixlore.dev>
References: <160956@nixpkgs.nixlore.dev> <160956.rc820182420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160956#discussion_r820197665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
> @@ -3,8 +3,9 @@
>  , rustPlatform
>  , fetchFromGitHub
>  , pkg-config
> -, dbus
> -, openssl
> +, dbusSupport ? stdenv.isLinux, dbus
> +, rustlsPreferredToOpenssl ? !stdenv.isLinux, openssl

I made a poor choice of wording here.  Tiny doesn't have an option that says "you should use rustls".  It effectively assumes that the user prefers openssl, and uses openssl if it can find it.  I meant the option name to indicate that the user's preference is the opposite of what tiny assumes.

Now I can see that my name choice could be misinterpreted as blessing one library over the other, which is definitely not what I intended. 

I like your choice much better, I will include that in the commit.

The jury is still out regarding openssl vs rustls.  As is inevitable for cryptography libraries, rustls has quite a lot of assembler (wrapped in `unsafe` blocks) in it, so the memory-safety guarantees of "safe rust" are not as meaningful as they are in most situations.  Rustls is also far less battle-tested than openssl.  On the other hand, rustls is far simpler than openssl.
