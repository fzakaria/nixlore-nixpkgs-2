From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 04 Mar 2021 06:07:03 +0000
Message-ID: <105026.rc587172323@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.23cae56ca720@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.23cae56ca720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r587172323
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -377,6 +377,13 @@ rec {
>      };
>    };
>  
> +  apple-m1 = {
> +    gcc = {
> +      arch = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc";
> +      cpu = "apple-a13";

GCC doesn't like either of these things:

* https://gcc.gnu.org/onlinedocs/gcc/AArch64-Options.html

But we force them in wrappers. Is there a better way?
