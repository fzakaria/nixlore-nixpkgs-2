From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evolution: disable hardware accelerated HTML rendering
Date: Mon, 18 Apr 2022 07:09:56 +0000
Message-ID: <169170.patch.a937a7ef30ef@nixpkgs.nixlore.dev>
In-Reply-To: <169170@nixpkgs.nixlore.dev>
References: <169170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169170/commits/a937a7ef30efbf78e2779db459ed9e1b3f0883fb
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... because this causes problems for some users. For affected people,
the email composer becomes non-functional.
---
 .../networking/mailreaders/evolution/evolution/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
index 9aac3db3594c..df13f4249b57 100644
--- a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
+++ b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
@@ -112,6 +112,13 @@ stdenv.mkDerivation rec {
     "big-parallel"
   ];
 
+  # On some systems (at least, Intel TGL iGPU), the email composer is
+  # broken since Webkit enables accelerated rending by default in
+  # 2.36. See #168645.
+  preFixup = ''
+    gappsWrapperArgs+=(--set WEBKIT_DISABLE_COMPOSITING_MODE 1)
+  '';
+
   doCheck = true;
 
   passthru = {
