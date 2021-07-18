From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bisq-desktop: Nix package improvements
Date: Sun, 18 Jul 2021 11:46:08 +0000
Message-ID: <130511.rc671829739@nixpkgs.nixlore.dev>
In-Reply-To: <130511.patch.1405110f5692@nixpkgs.nixlore.dev>
References: <130511@nixpkgs.nixlore.dev> <130511.patch.1405110f5692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130511#discussion_r671829739
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -60,16 +40,26 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  buildPhase = ''
> +    # Replace the embedded Tor binary (which is in a Tar achive)
> +    # with one from Nixpkgs.
> +
> +    mkdir -p native/linux/x64/
> +    cp ${tor}/bin/tor ./

It's better not to rely on the property that `tor` still works when copied to a new location. A more robust solution is to package a tiny script that `exec`s the original nixpkgs tor binary in its normal location.
