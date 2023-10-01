From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg/lolcat-rs
Date: Sun, 01 Oct 2023 21:29:29 +0000
Message-ID: <258479.rc1342190595@nixpkgs.nixlore.dev>
In-Reply-To: <258479.rc1342190030@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev> <258479.rc1342190030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479#discussion_r1342190595
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lolcat-rs/default.nix b/pkgs/tools/misc/lolcat-rs/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchgit, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lolcat-rs";
> +  version = "1.5.0";
> +
> +  src = fetchgit {

I think in this specific case `fetchCrate` may make more sense, because the upstream doesn't tag releases on GitHub.

```nix
  src = fetchCrate {
    crateName = "lolcat";
    inherit version;
    hash = "sha256-RVYmBfF9BlS9WSBcnptlgZ2nF7b7NC+58cZMHVX7SxQ=";
  };
```
