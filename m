From: "Victor Bjelkholm" <git@victor.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Change initialHashedPassword to initialPassword
Date: Fri, 27 Nov 2020 13:36:27 +0000
Message-ID: <105143.patch.ced7458e82cf@nixpkgs.nixlore.dev>
In-Reply-To: <105143@nixpkgs.nixlore.dev>
References: <105143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105143/commits/ced7458e82cfcfb4d31e1f65b3d3ea9cda67e586
X-GitHub-Login: victorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the value is clear text, not hashed, it should use initialPassword instead, otherwise login won't work with the provided password.
---
 nixos/doc/manual/installation/changing-config.xml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/changing-config.xml b/nixos/doc/manual/installation/changing-config.xml
index 4288806d5eb2..36b7f1c8d3d9 100644
--- a/nixos/doc/manual/installation/changing-config.xml
+++ b/nixos/doc/manual/installation/changing-config.xml
@@ -78,7 +78,7 @@
   <literal>mutableUsers = false</literal>. Another way is to temporarily add
   the following to your configuration:
 <screen>
-<link linkend="opt-users.users._name_.initialHashedPassword">users.users.your-user.initialHashedPassword</link> = "test";
+<link linkend="opt-users.users._name_.initialPassword">users.users.your-user.initialPassword</link> = "test";
 </screen>
   <emphasis>Important:</emphasis> delete the $hostname.qcow2 file if you have
   started the virtual machine at least once without the right users, otherwise
@@ -95,3 +95,4 @@
 </screen>
  </para>
 </chapter>
+
