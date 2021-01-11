From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow_2: add TensorFlow 2 as a library
Date: Mon, 11 Jan 2021 17:30:07 +0000
Message-ID: <103292.rc555218693@nixpkgs.nixlore.dev>
In-Reply-To: <103292@nixpkgs.nixlore.dev>
References: <103292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103292#discussion_r555218693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow/bin_2.nix b/pkgs/development/libraries/science/math/tensorflow/bin_2.nix
> @@ -0,0 +1,77 @@
> [...]
> +, fetchurl
> +, addOpenGLRunpath
> +, cudaSupport ? false, symlinkJoin, cudatoolkit, cudnn, nvidia_x11
> +}:
> +
> +with stdenv.lib;
> +let
> +  unavailable = throw "libtensorflow is not available for this platform!";

Please use broken and do not throw here or better platforms. I think that should be enough.
