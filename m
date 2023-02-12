From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: use nix-update-script
Date: Sun, 12 Feb 2023 11:41:17 +0000
Message-ID: <215906.c1427010640@nixpkgs.nixlore.dev>
In-Reply-To: <215906@nixpkgs.nixlore.dev>
References: <215906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215906#issuecomment-1427010640
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update script returns 0 but `cargoHash` is not filled.

```shell
$ nix-shell maintainers/scripts/update.nix --argstr package rust-analyzer-unwrapped

Going to be running update for following packages:
 - rust-analyzer-unwrapped-2023-01-30

Press Enter key to continue...

Running update for:
 - rust-analyzer-unwrapped-2023-01-30: UPDATING ...
 - rust-analyzer-unwrapped-2023-01-30: DONE.

Packages updated!

$ git diff --no-ext-diff | cat
diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index 47028160d17..bd6758bd912 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -13,14 +13,14 @@

 rustPlatform.buildRustPackage rec {
   pname = "rust-analyzer-unwrapped";
-  version = "2023-01-30";
-  cargoSha256 = "sha256-ONziMXbMPDoIb44mOJCg5O1QOo5o13kaGb+b6Qp3Ikk=";
+  version = "2023-02-06";
+  cargoSha256 = "";

   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = version;
-    sha256 = "sha256-W8abw+8SuxSMMBH4ydfawdC6zwPHQwhHerFEXkB4oU4=";
+    sha256 = "sha256-apIUZwMwZkWqd7anSGcI1g+2rYfd5GoxIpFFabUFYBU=";
   };

   auditable = true; # TODO: remove when this is the default
```
