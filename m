From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 23:25:06 +0000
Message-ID: <124556.rc766230653@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc766178370@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc766178370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r766230653
X-GitHub-Login: andrew-d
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

FWIW, on my M1 Pro, benchmarked with `hyperfine`:

* No sanitizers: 0.4 ms ± 0.3 ms
* With `-fsanitize=address` alone: 50.6 ms ± 0.8 ms
* With `-fsanitize=undefined` alone: 2.6 ms ± 0.4 ms
* With both: 51.7 ms ± 1.3 ms

So perhaps we can keep `-fsanitize=undefined` by default?
