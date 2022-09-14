From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: enable strictDeps
Date: Wed, 14 Sep 2022 00:03:07 +0000
Message-ID: <191086.rc970179507@nixpkgs.nixlore.dev>
In-Reply-To: <191086.rc970159245@nixpkgs.nixlore.dev>
References: <191086@nixpkgs.nixlore.dev> <191086.rc970159245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191086#discussion_r970179507
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -150,35 +156,32 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>  
>    nativeBuildInputs = [
> -    meson # needs to be first

It needed to be "first"(actually just above cmake) to prevent cmake setting its configurePhase first

A var can be used to disable the cmake configurePhase but cmake is unnecessary so I just removed it
