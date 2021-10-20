From: "Cleeyv" <cleeyv@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: doc of wait_until_succeeds timeout
Date: Wed, 20 Oct 2021 18:32:33 +0000
Message-ID: <142393.patch.b7820225b485@nixpkgs.nixlore.dev>
In-Reply-To: <142393@nixpkgs.nixlore.dev>
References: <142393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142393/commits/b7820225b485917b99b1ed160ce0c52bc3a8fc7c
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/writing-nixos-tests.section.md    | 3 ++-
 .../manual/from_md/development/writing-nixos-tests.section.xml | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 8471e7608af9..dbaf218896c0 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -181,7 +181,8 @@ The following methods are available on machine objects:
 
 `wait_until_succeeds`
 
-:   Repeat a shell command with 1-second intervals until it succeeds.
+:   Repeat a shell command with 1-second intervals until it succeeds or
+    timeout is reached, e.g., `wait_until_succeeds( "cmd", timeout=30)`.
 
 `wait_until_fails`
 
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index 83a96d5bb224..bb632a920823 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -321,7 +321,8 @@ start_all()
       <listitem>
         <para>
           Repeat a shell command with 1-second intervals until it
-          succeeds.
+          succeeds or timeout is reached, e.g.,
+          <literal>wait_until_succeeds( &quot;cmd&quot;, timeout=30)</literal>.
         </para>
       </listitem>
     </varlistentry>
