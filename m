From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: init at 0.2
Date: Wed, 24 Feb 2021 11:32:23 +0000
Message-ID: <114038.rc581883236@nixpkgs.nixlore.dev>
In-Reply-To: <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
References: <114038@nixpkgs.nixlore.dev> <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114038#discussion_r581883236
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ocamlpro";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0s7ginh0g0fhw8xf9v58cx99a8q9jqsf4i0p134m5qzf84qpjwff";
> +  };
> +
> +  buildInputs = lib.optional (stdenv.hostPlatform.isWindows or stdenv.hostPlatform.isCygwin) ctypes;

I think this should be `targetPlatform` rather than `hostPlatform`. Not too relevant atm, but in case we can cross compile OCaml in the future this would be necessary.


The opam file also lists `ctypes-foreign`? Is that not necessary?
