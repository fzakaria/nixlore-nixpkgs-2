From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Mon, 24 Aug 2020 06:03:41 +0000
Message-ID: <91552.rc475360343@nixpkgs.nixlore.dev>
In-Reply-To: <91552.rc474697822@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.rc474697822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r475360343
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itm-tools/default.nix b/pkgs/development/tools/misc/itm-tools/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkg-config }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "itm-tools";
> +  version = "2019-11-15";

You need to change the hash as well:

```
hash mismatch in fixed-output derivation '/nix/store/45ikydicdgyi3d3w6zk26mj6p3dpi9bk-itm-tools-unstable-2019-11-15-vendor.tar.gz':
  wanted: sha256:1i2zfn8pk7v2cbws9iallc283pmfn3bqdqvp6cqj19hvkrxxs9p2
  got:    sha256:0rl2ph5igwjl7rwpwcf6afnxly5av7cd6va6wn82lxm606giyq75
```

BTW. if you keep the *allow edits from maintainers* option enabled, we do such minor fixes ourselves ;).
