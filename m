From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Thu, 21 Sep 2023 13:15:24 +0000
Message-ID: <255998.rc1333035734@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1332280324@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1332280324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1333035734
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -328,10 +332,29 @@ let
> [...]
> +      ./pybind11_protobuf_python_runtime_dep.patch
> +    ];
> +
>      postPatch = ''
>        # bazel 3.3 should work just as well as bazel 3.1
>        rm -f .bazelversion
>        patchShebangs .
> +      # pull newer pybind11_protobuf

Good point! I also converted that change to a patch so it won't silently fail when upstream updates `pybind11_protobuf`.
