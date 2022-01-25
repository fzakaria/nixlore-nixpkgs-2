From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famistudio: init at 3.3.0
Date: Tue, 25 Jan 2022 12:28:48 +0000
Message-ID: <147489.rc791662332@nixpkgs.nixlore.dev>
In-Reply-To: <147489.rc775960404@nixpkgs.nixlore.dev>
References: <147489@nixpkgs.nixlore.dev> <147489.rc775960404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147489#discussion_r791662332
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/famistudio/bin.nix b/pkgs/applications/audio/famistudio/bin.nix
> @@ -0,0 +1,65 @@
> [...]
> +, glib
> +, gtk2
> +, mono
> +, openal
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "famistudio-bin";

I think it's better to make a distinction between from-source and binary-patching from the get-go, when introducing a from-source package later on you avoid the problem of having to change around attribute names and sweeping the rug under some users' legs who want to continue using the official packages.

I don't know about all of Nixpkgs but when a binary-patching package for OpenWatcom 1.9 was introduced back in https://github.com/NixOS/nixpkgs/commit/c26e7f9aac4a12bc206d4461efd228697e1dd3a7 it had the `-bin` suffix too.
