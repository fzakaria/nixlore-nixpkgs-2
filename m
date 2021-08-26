From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 0.9.6.0 -> 2021.07.31
Date: Thu, 26 Aug 2021 09:56:52 +0000
Message-ID: <135707.rc696479084@nixpkgs.nixlore.dev>
In-Reply-To: <135707.patch.64058921ab4c@nixpkgs.nixlore.dev>
References: <135707@nixpkgs.nixlore.dev> <135707.patch.64058921ab4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135707#discussion_r696479084
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
> @@ -1,36 +1,65 @@
> [...]
> -  preBuild = ''
> -    patchShebangs src/tools
> -    patchShebangs bin
> +  buildFlags = [ "libs" ];
> +
> +  postPatch = ''
> +    patchShebangs ulib/gen_mllib.sh
>    '';

```suggestion
    substituteInPlace src/ocaml-output/Makefile --replace '$(COMMIT)' 'v${version}'
  '';
```

With this suggested change, running `fstar.exe --version` will report an accurate “commit” information.
