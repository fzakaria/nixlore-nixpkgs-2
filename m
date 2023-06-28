From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: extra module mangling to prevent runtime dependence
Date: Wed, 28 Jun 2023 08:45:00 +0000
Message-ID: <239474.rc1244893914@nixpkgs.nixlore.dev>
In-Reply-To: <239474.rc1241195847@nixpkgs.nixlore.dev>
References: <239474@nixpkgs.nixlore.dev> <239474.rc1241195847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239474#discussion_r1244893914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/extra-mangling.patch b/pkgs/development/compilers/nim/extra-mangling.patch
> @@ -0,0 +1,48 @@
> [...]
> +     let c = rel[i]
> +     case c
> +-    of 'a'..'z':
> +-      result.add c
> ++    of 'a'..'m':
> ++      result.add char(c.uint8 + 13)
> ++    of 'n'..'z':
> ++      result.add char(c.uint8 - 13)

Uppercase is mangled later: https://github.com/nim-lang/Nim/blob/devel/compiler/msgs.nim#L680
