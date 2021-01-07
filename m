From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: 3.1.1 -> 3.2.63
Date: Thu, 07 Jan 2021 09:26:11 +0000
Message-ID: <108621.rc553206324@nixpkgs.nixlore.dev>
In-Reply-To: <108621.rc553064966@nixpkgs.nixlore.dev>
References: <108621@nixpkgs.nixlore.dev> <108621.rc553064966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108621#discussion_r553206324
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -20,10 +20,16 @@ in stdenv.mkDerivation rec {
> [...]
> -  dontUnpack = true;
> +  doCheck = true;
> +
> +  # Work around the "unpacker appears to have produced no directories"
> +  # case that happens when the archive doesn't have a subdirectory.
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  buildInputs = [ unzip ];

done, thanks
