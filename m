From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Wed, 26 Apr 2023 15:45:24 +0000
Message-ID: <227914.rc1178071619@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1178071619
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix
> @@ -0,0 +1,14 @@
> +{ runBareCommand
> +, system
> +, bootstrap-seeds-src
> +}:
> +let
> +  throwSystem = throw "Unsupported system: ${system}";
> +  arch = {
> +    i686-linux = "x86";

Based on [my experience](https://github.com/roconnor/nixpkgs-bootstrap), this all works on `x86_64-linux` as well.

(edit: Oh I didn't realize that nix already knows it can compile i686 on x86_64.)
