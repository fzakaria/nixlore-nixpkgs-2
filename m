From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 26 Sep 2021 13:58:15 +0000
Message-ID: <107056.rc716208408@nixpkgs.nixlore.dev>
In-Reply-To: <107056.rc715959022@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.rc715959022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r716208408
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +, libjpeg # for hdf4 and hdf5
> +, enableLibtirpc ? stdenv.isLinux, libtirpc
> +, pythonInterpreter ? python3, python3
> +, enableMPI ? (stdenv.isLinux || stdenv.isDarwin)
> +# Choose mpich because of it builds on aarch and darwin
> +, libraryMPI ? mpich # alt: openmpi
> +, mpich
> +# Unfree optional dependency

> Remember to conditionally update `meta.licenses` accordingly.

This is not needed IMO, because no matter what is the license of `gnudatalanguage`, with szip enabled it will result in evaluating `szip` which will result in a evaluation failure for `gnudatalanguage` itself as well - with the known error message indicating what line the evaluation failure came from which indicates what package in the dependencies has an unfree license..
