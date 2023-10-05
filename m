From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: add security.really
Date: Thu, 05 Oct 2023 12:31:06 +0000
Message-ID: <259159.rc1347348161@nixpkgs.nixlore.dev>
In-Reply-To: <259159.patch.b7279c226d9b@nixpkgs.nixlore.dev>
References: <259159@nixpkgs.nixlore.dev> <259159.patch.b7279c226d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259159#discussion_r1347348161
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/really/package.nix b/pkgs/by-name/re/really/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildPhase = ''
> +    gcc -o really -DREALLY_CHECK_GID=0 cprogs/{really.c,myopt.c}
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/man/man8}
> +    cp really $out/bin
> +    cp cprogs/really.8 $out/share/man/man8

Didn't work.

```
$ man really
No manual entry for really
```

Maybe it needs to be gzipped?
