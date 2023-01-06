From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: apply patch to fix behaviour of strverscmp(3)
Date: Fri, 06 Jan 2023 13:54:58 +0000
Message-ID: <209312.patch.b2e4926a1f0f@nixpkgs.nixlore.dev>
In-Reply-To: <209312@nixpkgs.nixlore.dev>
References: <209312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209312/commits/b2e4926a1f0fb0fa26a9369fc61c01a99c8999b0
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behaviour is important to at test suites of pkgsStatic.gsasl,
maybe to something else.

Closes: #209256
---
 pkgs/os-specific/linux/musl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index bef1fa6e33a6..5f6f823ca191 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -73,6 +73,12 @@ stdenv.mkDerivation rec {
       url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
       sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
     })
+
+    # Make behaviour of strverscmp(3) to match glibc.
+    (fetchurl {
+      url = "https://git.musl-libc.org/cgit/musl/patch/?id=b50eb8c36c20f967bd0ed70c0b0db38a450886ba";
+      sha256 = "sha256-QGCMTRyePDGZ/PScG2xhhl2C2htMJqWi2SwKLYaNfpw=";
+    })
   ];
   CFLAGS = [ "-fstack-protector-strong" ]
     ++ lib.optional stdenv.hostPlatform.isPower "-mlong-double-64";
