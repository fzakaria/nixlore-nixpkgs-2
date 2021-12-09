From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 22:20:22 +0000
Message-ID: <124556.rc766199220@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc766178370@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc766178370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r766199220
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -606,11 +606,20 @@ in
> [...]
> +          --replace " @CC@ " " ${cc}/bin/cc ${san} "
> +      '';
> +    in
> +      makeSetupHook { deps = [ dieHook ]; } script;
> +  in
> +    lib.makeOverridable f {
> +      cc = gcc;
> +      sanitizers = [ "undefined" "address" ];

@tfc we agree with you, but sanitizers are a huge overhead for short binaries. we've run a test of a binary that's just ten putenvs, and sanitizers slowed it down 25-fold (0.4ms per run without sanitizers, 10ms with sanitizers enabled). compared to bash wrappers it's still a 3x slowdown (3.5ms for bash). we would argue that that's just *too much* overhead for something that can be exhaustively tested, like the current wrappers can be. if there was an option to include custom code we'd *totally* want those sanitizers to be enabled at all times when custom code is involved though.
