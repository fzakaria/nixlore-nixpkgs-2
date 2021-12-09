From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 23:45:53 +0000
Message-ID: <124556.rc766238831@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc766177975@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc766177975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r766238831
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -606,11 +606,20 @@ in
> [...]
> +        substitute ${../build-support/setup-hooks/make-binary-wrapper.sh} $out \
> +          --replace " @CC@ " " ${cc}/bin/cc ${san} "
> +      '';
> +    in
> +      makeSetupHook { deps = [ dieHook ]; } script;
> +  in
> +    lib.makeOverridable f {
> +      cc = gcc;

If I remove the sanitizers, the error goes away - so I guess it has something to do with those
