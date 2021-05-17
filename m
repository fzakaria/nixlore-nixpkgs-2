From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: Fix python bindings
Date: Mon, 17 May 2021 10:26:31 +0000
Message-ID: <123342.rc633414185@nixpkgs.nixlore.dev>
In-Reply-To: <123342.patch.d08be77171b3@nixpkgs.nixlore.dev>
References: <123342@nixpkgs.nixlore.dev> <123342.patch.d08be77171b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123342#discussion_r633414185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -20,7 +21,7 @@ stdenv.mkDerivation rec {
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = lib.optionals stdenv.hostPlatform.isMusl
>      [ autoconf automake libtool ];
> -  buildInputs = lib.optional enablePython python;
> +  buildInputs = lib.optional enablePython [ python swig ];

```suggestion
  buildInputs = lib.optionals enablePython [ python swig ];
```
