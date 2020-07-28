From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: fixup of 322d13e
Date: Tue, 28 Jul 2020 00:46:20 +0000
Message-ID: <94046.patch.0ecdee53d88b@nixpkgs.nixlore.dev>
In-Reply-To: <94046@nixpkgs.nixlore.dev>
References: <94046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94046/commits/0ecdee53d88b45b137aeed0119f28cdec10fc1d7
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webkit should never be the default backend.
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 82ec598371ae..5af14805bd85 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -4,7 +4,7 @@
 , libxslt, gst_all_1 ? null
 , withPdfReader      ? true
 , withMediaPlayback  ? true
-, backend            ? "webkit"
+, backend            ? "webengine"
 }:
 
 assert withMediaPlayback -> gst_all_1 != null;
