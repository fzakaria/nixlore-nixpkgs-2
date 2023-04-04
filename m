From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:33:12 +0000
Message-ID: <223664.rc1157565844@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157506467@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157506467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157565844
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -529,7 +530,15 @@ in buildPythonPackage {
> [...]
>      tblib
> +    load_libstdcxx
>    ];
> +
> +  pythonImportsCheck = [
> +    "tensorflow"
> +    "tensorflow.compat.v1"
> +    "load_libstdcxx"

Yes, `load_libstdcxx` should always come last. Needs a comment
