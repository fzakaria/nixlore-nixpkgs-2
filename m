From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Sat, 12 Mar 2022 12:48:17 +0000
Message-ID: <163612.rc825297951@nixpkgs.nixlore.dev>
In-Reply-To: <163612.patch.c16653f880db@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev> <163612.patch.c16653f880db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#discussion_r825297951
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sipp/default.nix b/pkgs/development/tools/misc/sipp/default.nix
> @@ -1,29 +1,34 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv sipp $out/bin
>    '';
>  
> -  buildInputs = [ncurses libpcap];
> +  buildInputs = [ ncurses libpcap openssl ]
> +    ++ lib.optionals (stdenv.isLinux) lksctp-tools;

```suggestion
    ++ lib.optional (stdenv.isLinux) lksctp-tools;
```

You changed the semantic from list to package, so you need to use `optional` instead of `optionals`.
