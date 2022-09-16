From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/38] nixos/doc/writing-nixos-tests: Remove flake info for now
Date: Fri, 16 Sep 2022 18:45:12 +0000
Message-ID: <191540.patch.3ce417937435@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/3ce4179374352b1407b1800cb97c1e08a07db4ca
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/writing-nixos-tests.section.md       | 11 -----------
 .../development/writing-nixos-tests.section.xml      | 12 +-----------
 2 files changed, 1 insertion(+), 22 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 62da4f33d818..99704ec3c141 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -70,20 +70,9 @@ nix-build -A nixosTests.hostname
 Outside the `nixpkgs` repository, you can instantiate the test by first importing the NixOS library,
 
 ```nix
-# regular nix
 let nixos-lib = import (nixpkgs + "/nixos/lib") { };
 in
-```
 
-```nix
-# flake
-let nixos-lib = nixpkgs.lib.nixos;
-in
-```
-
-... and then invoking `runTest`, for example:
-
-```nix
 nixos-lib.runTest {
   imports = [ ./test.nix ];
   hostPkgs = pkgs;  # the Nixpkgs package set used outside the VMs
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index 6e27845b598d..32f5fdb77f50 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -88,19 +88,9 @@ nix-build -A nixosTests.hostname
         instantiate the test by first importing the NixOS library,
       </para>
       <programlisting language="bash">
-# regular nix
 let nixos-lib = import (nixpkgs + &quot;/nixos/lib&quot;) { };
 in
-</programlisting>
-      <programlisting language="bash">
-# flake
-let nixos-lib = nixpkgs.lib.nixos;
-in
-</programlisting>
-      <para>
-        … and then invoking <literal>runTest</literal>, for example:
-      </para>
-      <programlisting language="bash">
+
 nixos-lib.runTest {
   imports = [ ./test.nix ];
   hostPkgs = pkgs;  # the Nixpkgs package set used outside the VMs
