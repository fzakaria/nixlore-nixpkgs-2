From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] limitcpu: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:09:54 +0000
Message-ID: <601582.patch.b489cc31e47a@nixpkgs.nixlore.dev>
In-Reply-To: <601582@nixpkgs.nixlore.dev>
References: <601582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601582/commits/b489cc31e47a570005facf7a3fe60c9b5e9cb19e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limitcpu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/limitcpu/package.nix b/pkgs/by-name/li/limitcpu/package.nix
index 10ab5b831da5..a2ecdced72d1 100644
--- a/pkgs/by-name/li/limitcpu/package.nix
+++ b/pkgs/by-name/li/limitcpu/package.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
     url = "mirror://sourceforge/limitcpu/cpulimit-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-Wf/rGjUXr+RZmHFL6EGSYKQ2MvfOwI8LAmwezN/1fPw=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
 
   buildFlags = with stdenv.hostPlatform; [
     (
