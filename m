From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-hypervisor-firmware: fix build
Date: Tue, 26 Sep 2023 09:45:27 +0000
Message-ID: <257345.rc1336938986@nixpkgs.nixlore.dev>
In-Reply-To: <257345.patch.78f1398f6e75@nixpkgs.nixlore.dev>
References: <257345@nixpkgs.nixlore.dev> <257345.patch.78f1398f6e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257345#discussion_r1336938986
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -24,7 +25,9 @@ let
>      };
>    };
>  
> -  inherit (cross) rustPlatform;
> +  rustPlatform = cross.makeRustPlatform {

```suggestion
  # inherit (cross) rustPlatform;
  # ^ breaks because we are doing a no_std embedded build with a custom sysroot,
  # but the fast_cross rustc wrapper already passes a sysroot argument
  rustPlatform = cross.makeRustPlatform {
```
