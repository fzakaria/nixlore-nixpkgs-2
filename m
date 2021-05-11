From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin packages: Get ready for cross
Date: Tue, 11 May 2021 04:11:40 +0000
Message-ID: <122527.rc629832565@nixpkgs.nixlore.dev>
In-Reply-To: <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
References: <122527@nixpkgs.nixlore.dev> <122527.patch.7bba32a069ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122527#discussion_r629832565
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libresolv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libresolv/default.nix
> @@ -1,37 +1,39 @@
> [...]
> -    cc -I. -c res_mkupdate.c
> -    cc -I. -c res_query.c
> -    cc -I. -c res_send.c
> -    cc -I. -c res_sendsigned.c
> -    cc -I. -c res_update.c
> -    cc -dynamiclib -install_name $out/lib/libresolv.9.dylib -current_version 1.0.0 -compatibility_version 1.0.0 -o libresolv.9.dylib *.o
> +  buildPhase = lib.optionalString (!headersOnly) ''
> +    ${stdenv.cc.targetPrefix or ""}cc -I. -c dns_util.c

```suggestion
    $CC -I. -c dns_util.c
```
