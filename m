From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Fri, 28 Apr 2023 20:57:26 +0000
Message-ID: <228714.rc1180814476@nixpkgs.nixlore.dev>
In-Reply-To: <228714.patch.10396d0f86dc@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev> <228714.patch.10396d0f86dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#discussion_r1180814476
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
> @@ -1,35 +1,34 @@
> [...]
> -  patches = lib.optional stdenv.hostPlatform.isLoongArch64 ./sigsegv-loongarch.patch;
> +  patches = [
> +    ./fix-dash-p-with-pcre2.patch
> +  ];
>  
> -  # Perl is needed for testing
> -  nativeBuildInputs = [ perl ] ++ lib.optional stdenv.hostPlatform.isLoongArch64 autoreconfHook;
> +  checkInputs = [ perl ];

```suggestion
  nativeCheckInputs = [ perl ];
```
