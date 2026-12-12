From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ifmetric: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:05:58 +0000
Message-ID: <601513.patch.687787563283@nixpkgs.nixlore.dev>
In-Reply-To: <601513@nixpkgs.nixlore.dev>
References: <601513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601513/commits/6877875632837cf96a74d84b8ec7a12f963a163d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifmetric/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/if/ifmetric/package.nix b/pkgs/by-name/if/ifmetric/package.nix
index 50586e8fd180..675d2788c3e0 100644
--- a/pkgs/by-name/if/ifmetric/package.nix
+++ b/pkgs/by-name/if/ifmetric/package.nix
@@ -14,7 +14,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1v0s5x81jzwnnl7hr254d4nkyc8qcv983pzr6vqmbr9l9q553a0g";
   };
 
-  buildInputs = [ lynx ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ lynx ];
 
   patches = [
     # Fixes an issue related to the netlink API.
