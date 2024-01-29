From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Mon, 29 Jan 2024 13:39:33 +0000
Message-ID: <258392.rc1469605995@nixpkgs.nixlore.dev>
In-Reply-To: <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1469605995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -94,18 +107,17 @@ stdenv.mkDerivation rec {
>      python3Packages.python
>      protobuf_21
>    ] ++ lib.optionals pythonSupport (with python3Packages; [
> -    setuptools
> -    wheel
>      pip
> +    python3Packages.python

Is already passed in unconditionally.
