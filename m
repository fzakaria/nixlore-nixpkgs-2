From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update socket2 in (some) packages for Rust 1.64 compatibility
Date: Fri, 07 Oct 2022 09:25:32 +0000
Message-ID: <194845.rc989884837@nixpkgs.nixlore.dev>
In-Reply-To: <194845.patch.052dca32e2cb@nixpkgs.nixlore.dev>
References: <194845@nixpkgs.nixlore.dev> <194845.patch.052dca32e2cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194845#discussion_r989884837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mozwire/default.nix b/pkgs/tools/networking/mozwire/default.nix
> @@ -8,12 +14,28 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    # Rust 1.64.
> +    (fetchpatch {
> +      name = "1-update-clap-and-fix-for-rust-1.64.patch";
> +      url = "https://github.com/NilsIrl/MozWire/commit/ebf05d2667e92e85a3d94eb3eb08520b6e7c416b.patch";
> +      hash = "sha256-CMSUlu4cskcxsy8PAipSev86o9nK/N3LyMRg8e9h6tc=";
> +    })
> +    (fetchpatch {
> +      name = "2-update-clap-and-fix-for-rust-1.64.patch";

```suggestion
      name = "update-clap-and-fix-for-rust-1.64-part-1.patch";
      url = "https://github.com/NilsIrl/MozWire/commit/ebf05d2667e92e85a3d94eb3eb08520b6e7c416b.patch";
      hash = "sha256-CMSUlu4cskcxsy8PAipSev86o9nK/N3LyMRg8e9h6tc=";
    })
    (fetchpatch {
      name = "update-clap-and-fix-for-rust-1.64-part-2.patch";
```
