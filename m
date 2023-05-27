From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport: mark as broken on <64 bit platforms
Date: Sat, 27 May 2023 11:48:46 +0000
Message-ID: <234416.patch.187ae439742f@nixpkgs.nixlore.dev>
In-Reply-To: <234416@nixpkgs.nixlore.dev>
References: <234416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234416/commits/187ae439742fb2b4199583199b558d454c389b9c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12be07b11c114e5c08d1231cb76709093f78c5a4)
---
 pkgs/servers/teleport/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 80a419cd7064..8ff61ce862b6 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -160,5 +160,8 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ arianvp justinas sigma tomberek freezeboy ];
     platforms = platforms.unix;
+    # go-libfido2 is broken on platforms with less than 64-bit because it defines an array
+    # which occupies more than 31 bits of address space.
+    broken = stdenv.hostPlatform.parsed.cpu.bits < 64;
   };
 }
