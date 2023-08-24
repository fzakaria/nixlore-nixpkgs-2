From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Thu, 24 Aug 2023 15:07:30 +0000
Message-ID: <250615.r1593842947@nixpkgs.nixlore.dev>
In-Reply-To: <250615@nixpkgs.nixlore.dev>
References: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615#pullrequestreview-1593842947
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wasn't able to make it work without this patch:
```patch
--- a/pkgs/development/compilers/rust/1_71.nix
+++ b/pkgs/development/compilers/rust/1_71.nix
@@ -52,7 +52,7 @@ import ./default.nix {
     mips64el-unknown-linux-gnuabi64 = "de5fd0b249fbb95b9b67928ba08d7ec49f18f0ae25cbe1b0ede3c02390d7b93a";
   };
 
-  selectRustPackage = pkgs: pkgs.rust_1_71;
+  selectRustPackage = pkgs: pkgs.rust;
 
   rustcPatches = [ ];
 }
```

but lgtm if you managed to make this work

one nitpick in the commit message: `cargo-audit` -> `cargo-auditable`, though it can be edited with a squash merge so we don't have to wait for ofborg again

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
