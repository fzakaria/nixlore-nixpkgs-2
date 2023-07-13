From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: supply Rust compiler for M115+
Date: Thu, 13 Jul 2023 19:51:41 +0000
Message-ID: <243319.rc1262994318@nixpkgs.nixlore.dev>
In-Reply-To: <243319.patch.7261c52fedfe@nixpkgs.nixlore.dev>
References: <243319@nixpkgs.nixlore.dev> <243319.patch.7261c52fedfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243319#discussion_r1262994318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -308,6 +309,11 @@ let
>        # To fix the build as we don't provide libffi_pic.a
>        # (ld.lld: error: unable to find library -l:libffi_pic.a):
>        use_system_libffi = true;
> +    } // optionalAttrs (chromiumVersionAtLeast "115") {
> +      # Use nixpkgs Rust compiler instead of the one shipped by Chromium.
> +      # We do intentionally not set rustc_version as nixpkgs will never do incremental
> +      # rebuilds, thus leaving this empty is fine.
> +      rust_sysroot_absolute = "${rustc}";

```suggestion
      rust_sysroot_absolute = rustc;
```
