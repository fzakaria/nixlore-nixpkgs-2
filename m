From: "Mr Hedgehog" <hedgehog@mrhedgehog.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kratos: 0.9.0-alpha.3 -> 0.10.1
Date: Tue, 07 Jun 2022 17:03:55 +0000
Message-ID: <176755.patch.dae24930c7e4@nixpkgs.nixlore.dev>
In-Reply-To: <176755@nixpkgs.nixlore.dev>
References: <176755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176755/commits/dae24930c7e4d850ba82f0fe84c5326b167138a5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2211.section.xml   | 10 ++++++++++
 nixos/doc/manual/release-notes/rl-2211.section.md      |  2 ++
 pkgs/applications/misc/kratos/default.nix              |  6 +++---
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 550dddfaf352..c4ae09581481 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -308,6 +308,16 @@
           <literal>services.redis.servers.&lt;name&gt;.save = []</literal>
           instead of using the Redis default.
         </para>
+       </listitem>
+       <listitem>
+        <para>
+          The <literal>kratos</literal> package has been updated from
+          <literal>0.9.0-alpha.3</literal> to <literal>0.10.1</literal>.
+          This is the second beta release for kratos, and does have
+          breaking changes. See the
+          <link xlink:href="https://github.com/ory/kratos/releases/tag/v0.10.0">upstream
+          changelog</link> for more details on those breaking changes.
+        </para>
       </listitem>
       <listitem>
         <para>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index b652419bcf16..0df11bded65c 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -119,6 +119,8 @@ Use `configure.packages` instead.
 
 - The Redis module now disables RDB persistence when `services.redis.servers.<name>.save = []` instead of using the Redis default.
 
+- The `kratos` package has been updated from `0.9.0-alpha.3` to `0.10.1`. This is the second beta release for kratos, and does have breaking changes. See the [upstream changelog](https://github.com/ory/kratos/releases/tag/v0.10.0) for more details on those breaking changes.
+
 - Matrix Synapse now requires entries in the `state_group_edges` table to be unique, in order to prevent accidentally introducing duplicate information (for example, because a database backup was restored multiple times). If your Synapse database already has duplicate rows in this table, this could fail with an error and require manual remediation.
 
 - `dockerTools.buildImage` deprecates the misunderstood `contents` parameter, in favor of `copyToRoot`.
diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
index a2892e9fa894..529544d30fa2 100644
--- a/pkgs/applications/misc/kratos/default.nix
+++ b/pkgs/applications/misc/kratos/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "kratos";
-  version = "0.9.0-alpha.3";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "ory";
     repo = "kratos";
     rev = "v${version}";
-    sha256 = "1x6g5mbbz1nkqi814dcyvdn8dyizpilzsb9cqijw0kpw4y3px757";
+    sha256 = "sha256-Ld2N7w9jQLkzCww1Sex5nEBZf6e9XIUnbfPOjcFAYQA=";
   };
 
-  vendorSha256 = "1v29g302zqh7sc5s53dyz1mki0iijnr6nfj4fajayz2n7bfw3kh1";
+  vendorSha256 = "sha256-9zXoJ+c1aPWDqasechC4ModWE0+sfMqZzp/Pph/mYcs=";
 
   subPackages = [ "." ];
 
