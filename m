From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 7zz: 21.01 -> 21.04
Date: Wed, 10 Nov 2021 03:57:14 +0000
Message-ID: <145031.rc746230259@nixpkgs.nixlore.dev>
In-Reply-To: <145031.rc746173067@nixpkgs.nixlore.dev>
References: <145031@nixpkgs.nixlore.dev> <145031.rc746173067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145031#discussion_r746230259
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,47 +1,45 @@
> [...]
>  
> -  src = fetchurl { inherit url sha256; };
> -  sourceRoot = ".";
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=maybe-uninitialized" ];
>  
> -  nativeBuildInputs = [ autoPatchelfHook ];
> -  buildInputs = [ stdenv.cc.cc.lib ];
> +  nativeBuildInputs = [ gnugrep p7zip ];

We can use `unar` for extraction: 
```nix
unpackCmd = "unar $src -D";
```
