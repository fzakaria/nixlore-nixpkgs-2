From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Sat, 01 May 2021 22:31:05 +0000
Message-ID: <111641.rc624574984@nixpkgs.nixlore.dev>
In-Reply-To: <111641.rc576613227@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev> <111641.rc576613227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#discussion_r624574984
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ppxfind
> +  ];
> +
> +  propagatedBuildInputs = [
> +    cmdliner
> +    ppx_deriving
> +    ppx_tools
> +    ppxlib

`ppx_tools` is not needed anymore in the new version [0.6.0](https://github.com/hammerlab/ppx_deriving_cmdliner/releases/tag/v0.6.0).

It seems that `ppxlib` still needs to be propagated. Otherwise one has to explicitly mention it when compiling a test package which depends on `ppx_deriving_cmdliner`.
