From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc: Document how to leverage packages with extensions/subpackages.
Date: Sun, 07 Nov 2021 20:54:30 +0000
Message-ID: <145011.patch.5ce7cd01d42a@nixpkgs.nixlore.dev>
In-Reply-To: <145011@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011/commits/5ce7cd01d42a5621896700cb95da6e90db080f1c
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With suggestions from GH PR thread, ref.
https://github.com/NixOS/nixpkgs/pull/145011#discussion_r744319894

Co-authored-by: Artturi <Artturin@artturin.com>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../customizing-packages.section.md           | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index bceeeb2d7a16..3223a908d410 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -12,6 +12,29 @@ Unfortunately, Nixpkgs currently lacks a way to query available
 configuration options.
 :::
 
+::: {.note}
+However, many packages in the `nix` store come with extensions one might add.
+Examples include:
+- [`python310Packages.requests`](https://search.nixos.org/packages/query=python310Packages.requests)
+- [`passExtensions.pass-otp`](https://search.nixos.org/packages/query=passExtensions.pass-otp)
+
+You can use them like this:
+```nix
+environment.systemPackages = with pkgs; [
+  sl
+  (pass.withExtensions (subpkgs: with subpkgs; [
+    pass-audit
+    pass-otp
+    pass-genphrase
+  ]))
+  (python3.withPackages (subpkgs: with subpkgs; [
+      requests
+  ]))
+  cowsay
+];
+```
+:::
+
 Apart from high-level options, it's possible to tweak a package in
 almost arbitrary ways, such as changing or disabling dependencies of a
 package. For instance, the Emacs package in Nixpkgs by default has a
