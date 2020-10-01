From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Thu, 01 Oct 2020 21:59:17 +0000
Message-ID: <99304.rc498533943@nixpkgs.nixlore.dev>
In-Reply-To: <99304.patch.2b16ff345726@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev> <99304.patch.2b16ff345726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#discussion_r498533943
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -9,24 +10,28 @@
> [...]
>  
> -  makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> -    "CFGPATH=/etc/nncp.hjson"
> -    "SENDMAIL=/run/wrappers/bin/sendmail"
> -  ];
> +  installPhase = ''
> +    export PREFIX=${placeholder "out"}

No need for `placeholder` here.

Either

```sh
export PREFIX=$out
```

Or

```nix
  PREFIX = placeholder "out";
```

(Either is acceptable. I personally prefer the former.)
