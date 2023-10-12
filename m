From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: 0.23.0 -> 0.24.0
Date: Thu, 12 Oct 2023 11:23:17 +0000
Message-ID: <260560.rc1356673946@nixpkgs.nixlore.dev>
In-Reply-To: <260560.rc1356545040@nixpkgs.nixlore.dev>
References: <260560@nixpkgs.nixlore.dev> <260560.rc1356545040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260560#discussion_r1356673946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
> @@ -38,7 +38,21 @@ rustPlatform.buildRustPackage rec {
>        --prefix PATH : "${lib.makeBinPath [ less ]}"
>    '';
>  
> -  checkFlags = [ "--skip=pager_more" "--skip=pager_most" ];
> +  # Skip test cases which depends on `more`

or we can't

```
bat> command=`"more"`
bat> code=0
bat> stdout=""
bat> stderr=""
bat> ', /build/rustc-1.72.0-src/library/core/src/ops/function.rs:250:5
bat>
bat> ---- pager_more stdout ----
bat> thread 'pager_more' panicked at 'Unexpected stdout, failed var.contains(I am more)
bat> ├── var:
bat> └── var as str:
```

not going to dig into this now
