From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: init a bunch of libraries for the MirageOS xen target
Date: Tue, 30 Mar 2021 14:41:58 +0000
Message-ID: <118066.rc604162695@nixpkgs.nixlore.dev>
In-Reply-To: <118066.patch.980a2bed3bdb@nixpkgs.nixlore.dev>
References: <118066@nixpkgs.nixlore.dev> <118066.patch.980a2bed3bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118066#discussion_r604162695
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch b/pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch
> @@ -0,0 +1,12 @@
> [...]
> +index a03a217..824c379 100644
> +--- a/lib/bindings/mirage-xen.pc
> ++++ b/lib/bindings/mirage-xen.pc
> +@@ -1,6 +1,4 @@
> +-prefix=${pcfiledir}/../..
> +-exec_prefix=${prefix}
> +-libdir=${exec_prefix}/lib
> ++libdir=${pcfiledir}/../

Hmm normally we keep `prefix` and friends? And prefix is set to `$out` by default as a best effort.

I went into the rabbit hole a bit, looking at https://github.com/ocaml/dune/issues/1253 and linked issues like:

 - https://github.com/mirage/mirage-solo5/pull/61
 - https://github.com/ocaml/dune/issues/680
 - https://github.com/ocaml/dune/pull/3104

It looks like perhaps the pieces are there and those issues can be resolved?
