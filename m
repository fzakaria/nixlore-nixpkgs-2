From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 00:06:37 +0000
Message-ID: <213222.rc1090083360@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.5084ca9d5bce@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.5084ca9d5bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090083360
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-7PZNNUMaCZEBf0lOCqkquewRgZPooBOjIbGF7JlLnEo=";
> +  };
> +
> +  ARCH = arch;
> +
> +  outputs = [ "out" "ocaml_emu" "isabelle_model" "coq_model" "hol4_model" ];
> +
> +  preConfigure = "sed 's/^SAIL:=$(/SAIL:=sail #/' -i Makefile";

set `makeFlags = [ "SAIL=sail" ]` is normally enough, no need to patch the Makefile.
