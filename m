From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: honor systemdSupport
Date: Sat, 26 Feb 2022 22:36:31 +0000
Message-ID: <160979.rc815361491@nixpkgs.nixlore.dev>
In-Reply-To: <160979.rc815355964@nixpkgs.nixlore.dev>
References: <160979@nixpkgs.nixlore.dev> <160979.rc815355964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160979#discussion_r815361491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -161,7 +162,9 @@ stdenv.mkDerivation rec {
>    ) ++ lib.optionals stdenv.isLinux [
>      bubblewrap
>      libseccomp
> +  ] ++ lib.optionals systemdSupport [
>      systemd
> +  ] ++ lib.optionals stdenv.isLinux [

Okay, done.  I was trying to minimize rebuilds by keeping the derivation the same in the default case, but you're right long-term maintainability matters more.
