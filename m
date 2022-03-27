From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 22:41:12 +0000
Message-ID: <164646.rc835973082@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r835973082
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -83,6 +83,7 @@
>  , gssSupport ? true, libkrb5
>  , jemallocSupport ? true, jemalloc
>  , ltoSupport ? (stdenv.isLinux && stdenv.is64bit), overrideCC, buildPackages
> +, pgoSupport ? (stdenv.isLinux && stdenv.isx86_64), xvfb-run

```suggestion
, pgoSupport ? (stdenv.isLinux && stdenv.isx86_64 && hostPlatform == buildPlatform), xvfb-run
```

PGO should be disabled when cross-compiling.
