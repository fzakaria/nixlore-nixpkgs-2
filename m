From: "laikq" <55911173+laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/profiles/hardening: update User Namespaces info
Date: Mon, 21 Dec 2020 14:42:35 +0000
Message-ID: <107326.patch.92bde4cf4891@nixpkgs.nixlore.dev>
In-Reply-To: <107326@nixpkgs.nixlore.dev>
References: <107326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107326/commits/92bde4cf489163b2fa618d34ba83846bd55ae75e
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See commit ad9bfe2254e6205f94baa9c988063b0737911a23, which re-enabled the security.allowUserNamespaces feature, but only for the root user.
---
 nixos/doc/manual/configuration/profiles/hardened.xml | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/configuration/profiles/hardened.xml b/nixos/doc/manual/configuration/profiles/hardened.xml
index dc83fc837e2a..fbee799f4901 100644
--- a/nixos/doc/manual/configuration/profiles/hardened.xml
+++ b/nixos/doc/manual/configuration/profiles/hardened.xml
@@ -14,9 +14,8 @@
   This includes a hardened kernel, and limiting the system information
   available to processes through the <filename>/sys</filename> and
   <filename>/proc</filename> filesystems. It also disables the User Namespaces
-  feature of the kernel, which stops Nix from being able to build anything
-  (this particular setting can be overriden via
-  <xref linkend="opt-security.allowUserNamespaces"/>). See the
+  feature of the kernel for non-root users, which means you need to be root to
+  build anything. See the
   <literal
    xlink:href="https://github.com/nixos/nixpkgs/tree/master/nixos/modules/profiles/hardened.nix">
   profile source</literal> for further detail on which settings are altered.
