From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meteor: 1.12 -> 2.7.3
Date: Thu, 18 Aug 2022 00:29:50 +0000
Message-ID: <184931.rc948549874@nixpkgs.nixlore.dev>
In-Reply-To: <184931.rc948538960@nixpkgs.nixlore.dev>
References: <184931@nixpkgs.nixlore.dev> <184931.rc948538960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184931#discussion_r948549874
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/meteor/default.nix b/pkgs/servers/meteor/default.nix
> @@ -59,36 +59,36 @@ stdenv.mkDerivation {
> [...]
> -      popd
> -      substituteInPlace $out/tools/cli/main.js \
> -        --replace "@INTERPRETER@" "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -        --replace "@RPATH@" "${lib.makeLibraryPath [ stdenv.cc.cc zlib ]}" \
> -        --replace "@PATCHELF@" "${patchelf}/bin/patchelf"
> -
> -      # Patch node.
> +    # Patch Meteor to dynamically fixup shebangs and ELF metadata where

Thanks for the feedback!
I've split out the update sha commit and the formatting commit.

Also totally didn't know about the `.git-blame-ignore-revs` file, super cool. I've added the commit has to that file in a third commit as well.
