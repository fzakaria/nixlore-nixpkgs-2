From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Tue, 17 Nov 2020 14:57:07 +0000
Message-ID: <103783.rc525219268@nixpkgs.nixlore.dev>
In-Reply-To: <103783.rc524306957@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev> <103783.rc524306957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#discussion_r525219268
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,9 +1,209 @@
> [...]
> +  makeFlags =
> +    let
> +      arch = stdenv.lib.head (stdenv.lib.splitString "-" stdenv.system);
> +      march = { x86_64 = stdenv.hostPlatform.platform.gcc.arch or "x86-64"; i686 = "pentium4"; }.${arch}
> +              or (throw "unsupported architecture: ${arch}");
> +      # Julia requires Pentium 4 (SSE2) or better
> +      cpuTarget = { x86_64 = "x86-64"; i686 = "pentium4"; }.${arch}
> +                  or (throw "unsupported architecture: ${arch}");

How about `armv8-a+crc`? https://gcc.gnu.org/onlinedocs/gcc/AArch64-Options.html
