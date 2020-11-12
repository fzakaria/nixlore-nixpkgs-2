From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix static build
Date: Thu, 12 Nov 2020 01:53:01 +0000
Message-ID: <103270.rc521767585@nixpkgs.nixlore.dev>
In-Reply-To: <103270.rc521767011@nixpkgs.nixlore.dev>
References: <103270@nixpkgs.nixlore.dev> <103270.rc521767011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103270#discussion_r521767585
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audiofile/default.nix b/pkgs/development/libraries/audiofile/default.nix
> @@ -26,7 +27,25 @@ stdenv.mkDerivation rec {
> [...]
> +  # fail to build: https://github.com/NixOS/nixpkgs/issues/103215
> +  #
> +  # There might be a more sensible way to do this with autotools, but I am not
> +  # smart enough to discover it.
> +  preBuild = lib.optionalString static ''
> +    make -C libaudiofile $makeFlags
> +    sed -i "s/dependency_libs=.*/dependency_libs='''/" libaudiofile/libaudiofile.la
> +  '';

Sadly this does need to be in there, otherwise the linker tries to link libstdc++.so (as specified by libstdc++.la)
