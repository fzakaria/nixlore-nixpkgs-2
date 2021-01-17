From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Sun, 17 Jan 2021 19:21:56 +0000
Message-ID: <108983.rc559226132@nixpkgs.nixlore.dev>
In-Reply-To: <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev> <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#discussion_r559226132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -17,7 +18,8 @@ stdenv.mkDerivation rec {
>    version = "7.5";
>  
>    nativeBuildInputs = [ which pkgconfig automake autoconf libtool ];
> -  buildInputs = [ ncurses readline python mpi iv ];
> +  buildInputs = [ ncurses readline python iv ]
> +    ++ stdenv.lib.optional useMpi mpi;

```suggestion
    ++ lib.optional useMpi mpi;
```
