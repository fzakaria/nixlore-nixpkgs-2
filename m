From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: avoid use of lib.optional with list in inputs
Date: Mon, 04 Oct 2021 16:48:14 +0000
Message-ID: <140493.rc721541827@nixpkgs.nixlore.dev>
In-Reply-To: <140493.rc721492798@nixpkgs.nixlore.dev>
References: <140493@nixpkgs.nixlore.dev> <140493.rc721492798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140493#discussion_r721541827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
> @@ -12,9 +12,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ pkg-config meson ninja python3 ] ++ lib.optional stdenv.isDarwin [
> -    ApplicationServices

This part should be reverted, as it regresses from the target of one input per line we are gradually switching to in GNOME packages.
