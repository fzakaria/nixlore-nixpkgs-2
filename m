From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: init at 0.2
Date: Wed, 24 Feb 2021 17:35:18 +0000
Message-ID: <114038.rc582161193@nixpkgs.nixlore.dev>
In-Reply-To: <114038.rc581883236@nixpkgs.nixlore.dev>
References: <114038@nixpkgs.nixlore.dev> <114038.rc581883236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114038#discussion_r582161193
X-GitHub-Login: bcc32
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

> 
> 
> I think this should be `targetPlatform` rather than `hostPlatform`. Not too relevant atm, but in case we can cross compile OCaml in the future this would be necessary.

Thanks, fixed.
> 
> The opam file also lists `ctypes-foreign`? Is that not necessary?

At a glance, it seems `ctypes-foreign` is provided by `ocamlPackages.ctypes`, but I don't have a Windows machine with nix to test this on:

https://github.com/ocamllabs/ocaml-ctypes/blob/master/ctypes-foreign.opam
> 
> `ctypes-foreign` is just a virtual OPAM package that determines
> whether the foreign subpackage should built as part of ctypes.
> In order to actually get the ctypes package, you should also:
> 
>     opam install ctypes ctypes-foreign
> 
> You can verify the existence of the ocamlfind subpackage by:
> 
>     ocamlfind list | grep ctypes
> 

```
$ nix-shell -p ocamlPackages.ctypes ocamlPackages.findlib --run 'ocamlfind list | grep ctypes'
ctypes              (version: 0.17.1)
ctypes.foreign      (version: 0.17.1)
ctypes.foreign.base (version: 0.17.1)
ctypes.foreign.threaded (version: 0.17.1)
ctypes.foreign.unthreaded (version: 0.17.1)
ctypes.stubs        (version: 0.17.1)
ctypes.top          (version: 0.17.1)
```
