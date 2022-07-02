From: "Sofi" <sofi+git@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss-plugin-auth-ldap: fix ldaps connection issue
Date: Sat, 02 Jul 2022 16:24:30 +0000
Message-ID: <179923.patch.841cccb5793f@nixpkgs.nixlore.dev>
In-Reply-To: <179923@nixpkgs.nixlore.dev>
References: <179923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179923/commits/841cccb5793fa26271f16561b8205f8830aaa8e7
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/plugin-auth-ldap/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix b/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix
index 23425b0a2d00..7bff424d9f7e 100644
--- a/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix
+++ b/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/hydrian/TTRSS-Auth-LDAP/commit/557811efa15bab3b5044c98416f9e37264f11c9a.patch";
       sha256 = "sha256-KtDY0J1OYNTLwK7834lI+2XL1N1FkOk5zhinGY90/4A=";
     })
+    # https://github.com/hydrian/TTRSS-Auth-LDAP/pull/34
+    (fetchpatch {
+      url = "https://github.com/hydrian/TTRSS-Auth-LDAP/commit/b1a873f6a7d18231d2ac804d0146d6e048c8382c.patch";
+      sha256 = "sha256-t5bDQM97dGwr7tHSS9cSO7qApf2M8KNaIuIxbAjExrs=";
+    })
   ];
 
   installPhase = ''
