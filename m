From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 24 Apr 2023 09:19:20 +0000
Message-ID: <227914.rc1175010172@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1175010172
X-GitHub-Login: alyssais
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

Would it be better to set `system` properly on the derivations?  The user might have an i686-linux remote builder they can do the build on, for example.  (This would mean another parameter to `runBareCommand`.  At that point it might be worth getting rid of the indirection and calling `derivation` directly — that would make it easier for me to read at least, because I wouldn't have had to look up what `runBareCommand` is in a different file.)
