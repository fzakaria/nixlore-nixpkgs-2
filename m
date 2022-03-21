From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Mon, 21 Mar 2022 07:35:43 +0000
Message-ID: <165020.rc830820407@nixpkgs.nixlore.dev>
In-Reply-To: <165020.rc830819147@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.rc830819147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830820407
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -91,6 +91,7 @@ in {
>    gnu           = filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnu; })
>                    ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnueabi; })
>                    ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnueabihf; })
> +                  ++ filterDoubles (matchAttrs { kernel = parse.kernels.linux; abi = parse.abis.gnuabio32; })

```
nix-repl .
nix-repl> :b pkgsCross.mipsisa32r6-linux-gnu.stdenv
error: Unknown CPU type: mipsisa32r6
```
