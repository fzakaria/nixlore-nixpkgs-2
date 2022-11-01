From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Tue, 01 Nov 2022 10:09:02 +0000
Message-ID: <198093.rc1010276616@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1010276616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,103 @@
> [...]
> +  ++ lib.optional usempi [
> +    python3.pkgs.mpi4py
> +  ]
> +  ++ lib.optional rx3d [
> +    python3.pkgs.cython
> +    python3.pkgs.numpy
> +  ]
> +  ++ lib.optional stdenv.isDarwin [

```suggestion
  ] ++ lib.optional usempi [
    python3.pkgs.mpi4py
  ] ++ lib.optional rx3d [
    python3.pkgs.cython
    python3.pkgs.numpy
  ] ++ lib.optional stdenv.isDarwin [
```
