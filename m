From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.slixmpp: remove patch
Date: Sun, 28 May 2023 21:32:14 +0000
Message-ID: <234695.patch.42846a1387cc@nixpkgs.nixlore.dev>
In-Reply-To: <234695@nixpkgs.nixlore.dev>
References: <234695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234695/commits/42846a1387cc95595dd5004d042ffb98da16f239
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...w-extra-args-in-get_info_from_domain.patch | 36 -------------------
 1 file changed, 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/slixmpp/0001-xep_0030-allow-extra-args-in-get_info_from_domain.patch

diff --git a/pkgs/development/python-modules/slixmpp/0001-xep_0030-allow-extra-args-in-get_info_from_domain.patch b/pkgs/development/python-modules/slixmpp/0001-xep_0030-allow-extra-args-in-get_info_from_domain.patch
deleted file mode 100644
index 3f73ab91e3a2..000000000000
--- a/pkgs/development/python-modules/slixmpp/0001-xep_0030-allow-extra-args-in-get_info_from_domain.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 7b5ac168892dedc5bd6be4244b18dc32d37d00fd Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?F=C3=A9lix=20Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
-Date: Fri, 22 Apr 2022 15:26:05 +0200
-Subject: [PATCH] xep_0030: allow extra args in get_info_from_domain
-
-Aftermath of ea2d851a.
-
-http_upload from xep_0363 is now forwarding all its extra input args
-to get_info_from_domain. Sadly for us, get_info_from_domain won't
-accept any extra args passed that way and will yield a "got an
-unexpected keyword argument".
-
-Modifying get_info_from_domain to accept these extra args.
-
-I hit this bug by passing a timeout_callback argument to http_upload.
-Adding this scenario to the relevant integration test.
----
- itests/test_httpupload.py         | 1 +
- slixmpp/plugins/xep_0030/disco.py | 2 +-
- 2 files changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/slixmpp/plugins/xep_0030/disco.py b/slixmpp/plugins/xep_0030/disco.py
-index 37d453aa..9f9a45f2 100644
---- a/slixmpp/plugins/xep_0030/disco.py
-+++ b/slixmpp/plugins/xep_0030/disco.py
-@@ -307,7 +307,7 @@ class XEP_0030(BasePlugin):
-         return self.api['has_identity'](jid, node, ifrom, data)
-
-     async def get_info_from_domain(self, domain=None, timeout=None,
--                                   cached=True, callback=None):
-+                                   cached=True, callback=None, **iqkwargs):
-         """Fetch disco#info of specified domain and one disco#items level below
-         """
-
---
-2.35.1
