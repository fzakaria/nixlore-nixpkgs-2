From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cross.nix: test cross compilation to x86_64-netbsd
Date: Mon, 20 Sep 2021 14:47:37 +0000
Message-ID: <138711.patch.1cf6735342a2@nixpkgs.nixlore.dev>
In-Reply-To: <138711@nixpkgs.nixlore.dev>
References: <138711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138711/commits/1cf6735342a2daffc35f10afd863780a3663fb61
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 639c54a8a1e0..dae1244786e3 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -166,6 +166,9 @@ in
   i686-embedded = mapTestOnCross lib.systems.examples.i686-embedded embedded;
   x86_64-embedded = mapTestOnCross lib.systems.examples.x86_64-embedded embedded;
 
+  # TODO: fix cross compilation of nix{,Unstable} to netbsd and switch to common
+  x86_64-netbsd = mapTestOnCross lib.systems.examples.x86_64-netbsd embedded;
+
   # we test `embedded` instead of `linuxCommon` because very few packages
   # successfully cross-compile to Redox so far
   x86_64-redox = mapTestOnCross lib.systems.examples.x86_64-unknown-redox embedded;
