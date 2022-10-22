From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sorted-grep: init at 1.0
Date: Sat, 22 Oct 2022 03:32:22 +0000
Message-ID: <196866.rc1002320813@nixpkgs.nixlore.dev>
In-Reply-To: <196866.patch.21ad24291d35@nixpkgs.nixlore.dev>
References: <196866@nixpkgs.nixlore.dev> <196866.patch.21ad24291d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196866#discussion_r1002320813
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sorted-grep/default.nix b/pkgs/tools/text/sorted-grep/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    # Its Makefile is missing compiler flags and an install step
> +    rm -f Makefile
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    $CC -Wall -O2 -o sgrep sgrep.c

You forgot this

```suggestion
    ${stdenv.cc.targetPrefix}cc -Wall -O2 -o sgrep sgrep.c
```

(or maybe it didn't work?)
