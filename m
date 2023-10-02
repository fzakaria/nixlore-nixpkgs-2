From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release.nix: generate bootstrap tools for musl
Date: Mon, 02 Oct 2023 10:56:12 +0000
Message-ID: <258564.patch.ac279b4e1b71@nixpkgs.nixlore.dev>
In-Reply-To: <258564@nixpkgs.nixlore.dev>
References: <258564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258564/commits/ac279b4e1b714f7363e55b3b51a89b38296b8b0b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow us to regenerate our woefully out-of-date
aarch64-unknown-linux-gnu musl bootstrap tools, which can't compile
lots of modern code.

We could technically also do i686-unknown-linux-musl bootstrap tools,
but I don't know if there's demand for that, so it's best to wait and
see if somebody asks for it before we commit Hydra to it.
---
 pkgs/top-level/release.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index cfd89a893862..6f9db1f5769b 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -16,9 +16,11 @@
 , bootstrapConfigs ? [
     "aarch64-apple-darwin"
     "aarch64-unknown-linux-gnu"
+    "aarch64-unknown-linux-musl"
     "i686-unknown-linux-gnu"
     "x86_64-apple-darwin"
     "x86_64-unknown-linux-gnu"
+    "x86_64-unknown-linux-musl"
   ]
   # Strip most of attributes when evaluating to spare memory usage
 , scrubJobs ? true
