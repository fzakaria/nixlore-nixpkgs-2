From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 23:39:32 +0000
Message-ID: <124556.rc766236411@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc766177975@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc766177975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r766236411
X-GitHub-Login: pennae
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

huh, didn't realize clang doesn't come with `cc` links. try `stdenv.cc`, that will *definitely* have a `cc`.
