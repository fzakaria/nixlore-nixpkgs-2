From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Mon, 14 Feb 2022 04:32:23 +0000
Message-ID: <159099.rc805497804@nixpkgs.nixlore.dev>
In-Reply-To: <159099.rc805208999@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.rc805208999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r805497804
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -108,7 +108,8 @@ let
>        libjpeg_turbo
>        numpy
>        pkgs.flatbuffers
> -      pkgs.protobuf
> +      # See https://github.com/google/jax/issues/9534.
> +      pkgs.protobuf3_12

Well you sure sound like an expert to me 👍  At least I'm learning a lot here, which is great! Thank you so much for your detailed response!

Let me take a stab at patching. If that proves to be sufficiently complicated I vote that we merge this as is and try to fix in a future PR. Hopefully the SONAME versioning is sufficient to avoid conflicts. At minimum I think we should be compatible with `python3Packages.tensorflow`. From what I understand there's no way for us to eliminate the possibility of symbol collisions entirely since users could always import some arbitrary other python package that happens to depend load an so with a conflicting protobuf version anyway. So the best we can do is to try to be good nixpkgs citizens and follow the latest `protobuf`.
