From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 03:46:16 +0000
Message-ID: <121546.rc632889916@nixpkgs.nixlore.dev>
In-Reply-To: <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r632889916
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,87 @@
> [...]
> +    "--with-system-editline"
> +    "--with-fblog=/var/log/firebird"
> +    "--with-fbconf=/etc/firebird"
> +    "--with-fbsecure-db=/var/db/firebird/system"
> +    "--prefix=$out"
> +  ] ++ (lib.optional superServer "--enable-superserver");
>  
> +  configurePhase = ''

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
```
