From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Tue, 25 Apr 2023 02:11:16 +0000
Message-ID: <227914.rc1175943274@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1175024094@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1175024094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1175943274
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/stage0-posix-x86.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/stage0-posix-x86.nix
> @@ -0,0 +1,310 @@
> +# This is a translation of stage0-posix/stage0-posix/x86/mescc-tools-mini-kaem.kaem to nix

This one is a bit subtle. We have access to mini-kaem at this point but it doesn't support substituting environment variables. Without variables there's no way of passing in store inputs, or the `$out` path, other than as command line arguments directly. We can't dynamically generate the script in a string either as `builtins.toFile` will refuse to write anything with store paths in the content.
