From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] Move freebsd versioning error up to root cause
Date: Tue, 12 Sep 2023 18:29:52 +0000
Message-ID: <254801.patch.3181c6bb5a27@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/3181c6bb5a27d1305beea53d8e181a8d9efb629c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index b5572619e8d1..e6141bb1427a 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -11,7 +11,9 @@ lib.makeScope newScope (self: with self; {
   packages14 = self.overrideScope (_: _: { hostVersion = "freebsd14"; });
   packages15 = self.overrideScope (_: _: { hostVersion = "freebsd15"; });
 
-  hostVersion = ''${self.stdenv.hostPlatform.parsed.kernel.name}${builtins.toString (self.stdenv.hostPlatform.parsed.kernel.version or "")}'';
+  hostVersion = if self.stdenv.hostPlatform.isFreeBSD
+    then ''${self.stdenv.hostPlatform.parsed.kernel.name}${builtins.toString (self.stdenv.hostPlatform.parsed.kernel.version or "")}''
+    else throw "The freebsd packages must be parameterized by a specific FreeBSD version when not building for FreeBSD. Do you want freebsd.packages14 or perhaps pkgsCross.x86_64-freebsd14.freebsd?";
   hostArchBsd = {
     x86_64 = "amd64";
     aarch64 = "arm64";
