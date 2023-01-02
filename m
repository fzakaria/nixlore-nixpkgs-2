From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: fix uname.processor for powerpc and mips64
Date: Mon, 02 Jan 2023 00:27:54 +0000
Message-ID: <189967.rc1059809340@nixpkgs.nixlore.dev>
In-Reply-To: <189967.rc1057829627@nixpkgs.nixlore.dev>
References: <189967@nixpkgs.nixlore.dev> <189967.rc1057829627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189967#discussion_r1059809340
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -100,7 +100,12 @@ rec {
>          }.${final.parsed.kernel.name} or null;
>  
>           # uname -m
> -         processor = final.parsed.cpu.name;
> +         processor =
> +           if final.isPower64
> +           then "ppc64${lib.optionalString final.isLittleEndian "le"}"

Thanks for catching that.
