From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 94.0.2 -> 95.0
Date: Wed, 08 Dec 2021 10:54:53 +0000
Message-ID: <149590.rc764757250@nixpkgs.nixlore.dev>
In-Reply-To: <149590.patch.340ede9984c2@nixpkgs.nixlore.dev>
References: <149590@nixpkgs.nixlore.dev> <149590.patch.340ede9984c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149590#discussion_r764757250
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -297,6 +292,7 @@ buildStdenv.mkDerivation ({
>    ++ lib.optionals enableDebugSymbols [ "--disable-strip" "--disable-install-strip" ]
>  
>    ++ lib.optional enableOfficialBranding "--enable-official-branding"
> +  ++ lib.optional (lib.versionAtLeast version "95") "--without-wasm-sandboxed-libraries"

@matthewbauer Looks like we need wasilibc for this firefox release, but I fail to build it. Can you take a look?

```
❯ nix-build -A wasilibc
error: assertion ((stdenv).targetPlatform != (stdenv).hostPlatform) failed at /home/hexa/git/nixos/master/pkgs/top-level/all-packages.nix:11781:25
(use '--show-trace' to show detailed location information)
```

https://hacks.mozilla.org/2021/12/webassembly-and-back-again-fine-grained-sandboxing-in-firefox-95/
