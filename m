From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/78] dart.fetch-dart-deps: Expose the package cache files through passthru
Date: Sun, 13 Nov 2022 13:26:24 +0000
Message-ID: <201027.patch.b68a185b0f62@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/b68a185b0f6276340fa5aaf2d572c48d0e25a841
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/fetch-dart-deps/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
index acde38fc67e0..460bba2b1b62 100644
--- a/pkgs/build-support/dart/fetch-dart-deps/default.nix
+++ b/pkgs/build-support/dart/fetch-dart-deps/default.nix
@@ -158,4 +158,5 @@ in
   # work at all anyway due to https://github.com/NixOS/nix/issues/6660.
   name = "${name}-dart-deps-setup-hook";
   substitutions = { inherit deps; };
+  passthru.files = deps.outPath;
 }) ./setup-hook.sh
