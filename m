From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-sct: 20180605-eb1e851 -> unstable-2022-01-32
Date: Tue, 31 May 2022 12:09:24 +0000
Message-ID: <175451.rc885556561@nixpkgs.nixlore.dev>
In-Reply-To: <175451.patch.7844de536be8@nixpkgs.nixlore.dev>
References: <175451@nixpkgs.nixlore.dev> <175451.patch.7844de536be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175451#discussion_r885556561
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/go-sct/default.nix b/pkgs/tools/X11/go-sct/default.nix
> @@ -1,27 +1,33 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
>  
>    meta = with lib; {
>      description = "Color temperature setting library and CLI that operates in a similar way to f.lux and Redshift";
> +    homepage = "https://github.com/d4l3k/go-sct";
>      license = licenses.mit;
>      maintainers = with maintainers; [ cstrahan ];
>      platforms = platforms.linux ++ platforms.windows;

Not with our go:
```
ckie@cookiemonster ~ -> nix repl
Welcome to Nix 2.9.0pre20220428_4bb111c. Type :? for help.
nix-repl> :l <nixpkgs>
Added 16328 variables.
nix-repl> go.meta.platforms
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ]
```
```suggestion
    platforms = go.meta.platforms;
```
