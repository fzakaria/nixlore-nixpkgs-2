From: "Victor Borja" <vborja@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix import path.
Date: Sat, 14 Aug 2021 19:48:15 +0000
Message-ID: <134069.patch.9a62c51fdfa2@nixpkgs.nixlore.dev>
In-Reply-To: <134069@nixpkgs.nixlore.dev>
References: <134069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134069/commits/9a62c51fdfa2f73d66497a964932afcd6aa96048
X-GitHub-Login: vic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to create a simple flake with input:

```
{
     inputs.nixpkgs-lib.url = "github:NixOS/nixpkgs?dir=lib";
     outputs = {nixpkgs-lib, ...}: { };
}
```

Fails when trying to evaluate the nixpkgs-lib flake with an error like:

```
error: getting status of '/nix/store/xxxx-source/lib/lib': No such file or directory
(use '--show-trace' to show detailed location information)
```
---
 lib/flake.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/flake.nix b/lib/flake.nix
index f05bd40960a8..0b5e54d547c5 100644
--- a/lib/flake.nix
+++ b/lib/flake.nix
@@ -1,5 +1,5 @@
 {
   description = "Library of low-level helper functions for nix expressions.";
 
-  outputs = { self }: { lib = import ./lib; };
+  outputs = { self }: { lib = import ./.; };
 }
