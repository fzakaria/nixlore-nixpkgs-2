From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-hypervisor-firmware: fix build
Date: Sat, 29 Apr 2023 20:46:32 +0000
Message-ID: <228106.rc1181126181@nixpkgs.nixlore.dev>
In-Reply-To: <228106.rc1176586947@nixpkgs.nixlore.dev>
References: <228106@nixpkgs.nixlore.dev> <228106.rc1176586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228106#discussion_r1181126181
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
> @@ -41,6 +41,9 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-edi6/Md6KebKM3wHArZe1htUCg0/BqMVZKA4xEH25GI=";
>  
> +  # lld: error: unknown argument '-Wl,--undefined=AUDITABLE_VERSION_INFO'
> +  auditable = false;

Sorry, that's not working out, `-nostartfiles` doesn't work as desired here.
```patch
diff --git pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
index 42cc3ab07a8..24adc5d1fc0 100644
--- pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
+++ pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
@@ -3,6 +3,7 @@
 , makeRustPlatform
 , hostPlatform
 , targetPlatform
+, clang
 , lld
 }:

@@ -44,10 +45,12 @@ rustPlatform.buildRustPackage rec {
   RUSTC_BOOTSTRAP = 1;

   nativeBuildInputs = [
-    lld
+    clang lld
   ];

-  RUSTFLAGS = "-C linker=lld -C linker-flavor=ld.lld";
+  RUSTFLAGS = "-C linker=clang -C link-arg=-nostartfiles";

   # Tests don't work for `no_std`. See https://os.phil-opp.com/testing/
   doCheck = false;
```

The upstream rust-hypervisor-firmware project hardcoded `ld.lld`. Perhaps cargo-auditable should be more sensitive to the `linker-flavor`?
