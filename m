From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Sat, 22 Jul 2023 12:27:07 +0000
Message-ID: <244633.rc1271290861@nixpkgs.nixlore.dev>
In-Reply-To: <244633.rc1271279179@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.rc1271279179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271290861
X-GitHub-Login: NickCao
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

The `p11_get_runtime_directory` function and in turn the whole codebase contains no reference to `localstatedir`, I'm pretty sure it's unused.
