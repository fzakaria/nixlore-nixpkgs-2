From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackage.{cohttp,github-unix}: fix for OCaml 5.0
Date: Wed, 14 Jun 2023 11:17:36 +0000
Message-ID: <237686.rc1229432525@nixpkgs.nixlore.dev>
In-Reply-To: <237686.patch.021d3b1b2fbc@nixpkgs.nixlore.dev>
References: <237686@nixpkgs.nixlore.dev> <237686.patch.021d3b1b2fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237686#discussion_r1229432525
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/github/unix.nix b/pkgs/development/ocaml-modules/github/unix.nix
> @@ -6,7 +6,9 @@ buildDunePackage {
>    pname = "github-unix";
>    inherit (github) version src;
>  
> -  duneVersion = "3";
> +  postPatch = ''
> +    substituteInPlace unix/dune --replace 'github bytes' github

As a nit, this is inconsistent with other substitutions.
```suggestion
    substituteInPlace unix/dune --replace 'github bytes' 'github'
```
