From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkShell: make it buildable
Date: Sun, 02 Jan 2022 14:54:38 +0000
Message-ID: <153194.rc777220119@nixpkgs.nixlore.dev>
In-Reply-To: <153194.patch.60e0f3b62127@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev> <153194.patch.60e0f3b62127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194#discussion_r777220119
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -41,10 +41,14 @@ stdenv.mkDerivation ({
> [...]
> -    echo "This derivation is not meant to be built, aborting";
> -    echo
> -    exit 1
> +  phases = [ "buildPhase" ];
> +
> +  buildPhase = ''
> +    echo "-------------------------------------------" >> $out
> +    echo " Do not use this file. See the mkShell doc." >>$out

I don't quite understand why. Could you explain it here in the message?
