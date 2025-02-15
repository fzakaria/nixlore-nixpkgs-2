From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Sat, 15 Feb 2025 12:24:57 +0000
Message-ID: <194957.rc1957106501@nixpkgs.nixlore.dev>
In-Reply-To: <194957.patch.affd28f5393b@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev> <194957.patch.affd28f5393b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1957106501
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  configureFlags = lib.optional stdenv.isDarwin "--enable-infoplist";
> +
> +  meta = {
> +    description = "Emulates a smart card and makes it accessible through PC/SC";
> +    homepage = "http://frankmorgner.github.io/vsmartcard/virtualsmartcard/README.html";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.all;

Doesn't build on macOS:
```
  CCLD     libifdvpcd.la
Undefined symbols for architecture arm64:
  "_log_msg", referenced from:
      _IFDHCreateChannel in libifdvpcd_la-ifd-vpcd.o
      _IFDHCreateChannelByName in libifdvpcd_la-ifd-vpcd.o
      _IFDHControl in libifdvpcd_la-ifd-vpcd.o
      _IFDHCloseChannel in libifdvpcd_la-ifd-vpcd.o
      _IFDHGetCapabilities in libifdvpcd_la-ifd-vpcd.o
      _IFDHSetCapabilities in libifdvpcd_la-ifd-vpcd.o
      _IFDHSetProtocolParameters in libifdvpcd_la-ifd-vpcd.o
      ...
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

```suggestion
    platforms = lib.platforms.all;
    broken = stdenv.isDarwin;
```
