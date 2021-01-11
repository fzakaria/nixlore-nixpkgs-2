From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Mon, 11 Jan 2021 01:23:49 +0000
Message-ID: <108983.rc554653756@nixpkgs.nixlore.dev>
In-Reply-To: <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev> <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#discussion_r554653756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -54,7 +56,7 @@ stdenv.mkDerivation rec {
>    configureFlags = with stdenv.lib;
>                      [ "--with-readline=${readline}" "--with-iv=${iv}" ]
>                      ++  optionals (python != null)  [ "--with-nrnpython=${python.interpreter}" ]
> -                    ++ (if mpi != null then ["--with-mpi" "--with-paranrn"]
> +                    ++ (if useMpi then ["--with-mpi" "--with-paranrn"]

```suggestion
                    ++ lib.optioanls useMpi ["--with-mpi" "--with-paranrn"]
```
