From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] thunderbird: allow overwriting wrapped binary
Date: Thu, 23 Feb 2023 23:06:06 +0000
Message-ID: <217930.patch.f382bf1d802a@nixpkgs.nixlore.dev>
In-Reply-To: <217930@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930/commits/f382bf1d802a6622b2d6f51f782fd4f8511b2528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/mailreaders/thunderbird/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
index 0761232cc519..bb135568fdb5 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
@@ -16,7 +16,7 @@ args:
   # For that to work out of the box, it requires `gnupg` on PATH and
   # `gpgme` in `LD_LIBRARY_PATH`; we do this below.
   buildCommand = old.buildCommand + ''
-    wrapProgram $out/bin/thunderbird \
+    wrapProgram $out/bin/${browser.binaryName} \
       --prefix LD_LIBRARY_PATH ':' "${lib.makeLibraryPath [ gpgme ]}" \
       --prefix PATH ':' "${lib.makeBinPath [ gnupg ]}"
   '';
