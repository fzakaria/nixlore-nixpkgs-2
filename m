From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/documentation: properly reference apropos(1), mention man -k
Date: Fri, 24 Sep 2021 15:54:23 +0000
Message-ID: <139333.patch.6553d1d5e7c2@nixpkgs.nixlore.dev>
In-Reply-To: <139333@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333/commits/6553d1d5e7c27e0b62a6f01495a8541460c87c73
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

man -k is useful to mention as it is -- in constrast to apropos(1) --
actually required by POSIX.
---
 nixos/modules/misc/documentation.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index d107a1abbc56..8f09568ee093 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -114,7 +114,16 @@ in
         description = ''
           Whether to generate the manual page index caches.
           This allows searching for a page or
-          keyword using utilities like <literal>apropos(1)</literal>.
+          keyword using utilities like
+          <citerefentry>
+            <refentrytitle>apropos</refentrytitle>
+            <manvolnum>1</manvolnum>
+          </citerefentry>
+          and the <literal>-k</literal> option of
+          <citerefentry>
+            <refentrytitle>man</refentrytitle>
+            <manvolnum>1</manvolnum>
+          </citerefentry>.
         '';
       };
 
