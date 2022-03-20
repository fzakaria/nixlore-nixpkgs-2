From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64: have mips64el chips auto-detect abi=n64
Date: Sun, 20 Mar 2022 20:41:13 +0000
Message-ID: <161159.rc830670392@nixpkgs.nixlore.dev>
In-Reply-To: <161159.patch.7896b1d207b6@nixpkgs.nixlore.dev>
References: <161159@nixpkgs.nixlore.dev> <161159.patch.7896b1d207b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161159#discussion_r830670392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -470,6 +470,7 @@ rec {
>              if lib.versionAtLeast (parsed.cpu.version or "0") "6"
>              then abis.gnueabihf
>              else abis.gnueabi
> +          else if args.cpu=="mips64el" then abis.gnuabi64  # gnuabin32 is also possible on mips64

nitpick:

```suggestion
          else if args.cpu == "mips64el" then abis.gnuabi64  # gnuabin32 is also possible on mips64
```
