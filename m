From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 23:34:43 +0000
Message-ID: <124556.rc766234470@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc766177975@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc766177975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r766234470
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

I'm getting this error on my intel macbook pro (2019) after this change:
```sh
$ env NIX_PATH=nixpkgs=$PWD nix-shell -p makeBinaryWrapper --run "makeWrapper /usr/local/bin/python3 a"
/nix/store/mds0k4m8a9bpjmi2991qzkjvhc10lrix-hook/nix-support/setup-hook: line 39: /nix/store/5im8ywgl0cilxlysvrwdnhik954nivbm-clang-7.1.0/bin/cc: No such file or directory
```

Seems like `cc` doesn't exist here:
```
$ ls /nix/store/5im8ywgl0cilxlysvrwdnhik954nivbm-clang-7.1.0/bin/
clang			  clang-check	      clang-import-test      clang-rename	   diagtool
clang++			  clang-cl	      clang-include-fixer    clang-reorder-fields  find-all-symbols
clang-7			  clang-cpp	      clang-offload-bundler  clang-tidy		   hmaptool
clang-apply-replacements  clang-format	      clang-query	     clangd		   modularize
clang-change-namespace	  clang-func-mapping  clang-refactor	     cpp		   scan-build
```
