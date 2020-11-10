From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow_2: add TensorFlow 2 as a library
Date: Tue, 10 Nov 2020 19:13:27 +0000
Message-ID: <103292.rc520811605@nixpkgs.nixlore.dev>
In-Reply-To: <103292@nixpkgs.nixlore.dev>
References: <103292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103292#discussion_r520811605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow/bin_2.nix b/pkgs/development/libraries/science/math/tensorflow/bin_2.nix
> @@ -0,0 +1,77 @@
> [...]
> +  system = 
> +    if      stdenv.isLinux  then "linux"
> +    else if stdenv.isDarwin then "darwin"
> +    else unavailable;
> +
> +  platform =
> +    if stdenv.isx86_64 then "x86_64"
> +    else unavailable;

Why all of this? Isn't meta.platforms enough?
