From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: lib/flake
Date: Tue, 20 Apr 2021 18:01:00 +0000
Message-ID: <119967.patch.2cd41fb43257@nixpkgs.nixlore.dev>
In-Reply-To: <119967@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967/commits/2cd41fb4325765b87d7ce7a355b6ffd3b92e1772
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A subflake that can be indidividually accessed without also providing
an interface to the whole of nixpkgs.

Usage:
inputs.nixpkgs-lib.url = "github:NixOS/nixpkgs?dir=lib"
---
 lib/flake.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 lib/flake.nix

diff --git a/lib/flake.nix b/lib/flake.nix
new file mode 100644
index 000000000000..f05bd40960a8
--- /dev/null
+++ b/lib/flake.nix
@@ -0,0 +1,5 @@
+{
+  description = "Library of low-level helper functions for nix expressions.";
+
+  outputs = { self }: { lib = import ./lib; };
+}
