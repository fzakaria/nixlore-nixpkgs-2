From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Fri, 04 Mar 2022 11:25:58 +0000
Message-ID: <161162.rc819490350@nixpkgs.nixlore.dev>
In-Reply-To: <161162@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#discussion_r819490350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -463,6 +470,7 @@ rec {
>              if lib.versionAtLeast (parsed.cpu.version or "0") "6"
>              then abis.gnueabihf
>              else abis.gnueabi
> +          else if args.cpu=="mips64el" then abis.gnuabi64  # gnuabin32 is also possible on mips64

```suggestion
          else if args.cpu == "mips64el" then abis.gnuabi64  # gnuabin32 is also possible on mips64
```
