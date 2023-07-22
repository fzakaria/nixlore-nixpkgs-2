From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Sat, 22 Jul 2023 10:28:09 +0000
Message-ID: <244633.rc1271279179@nixpkgs.nixlore.dev>
In-Reply-To: <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271279179
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -25,66 +24,47 @@ stdenv.mkDerivation rec {
> [...]
> -  autoreconfPhase = ''
> -    NOCONFIGURE=1 ./autogen.sh
> -  '';
> -
> -  configureFlags = [
> -    "--enable-doc"
> -    "--sysconfdir=/etc"
> -    "--localstatedir=/var"

It would be passed the same way to `mesonFlags` but it does not look like it is used. The only reference I found with `git log -G` is hardcoded in https://github.com/p11-glue/p11-kit/blob/d98392beb309570c228090866d77e500bc9e30db/common/runtime.c#L51
