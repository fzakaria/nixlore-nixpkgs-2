From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Mon, 08 Mar 2021 12:24:21 +0000
Message-ID: <115189.c792721547@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#issuecomment-792721547
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien thanks a lot! I didn't know `format = "pyproject"` was a thing.

I used your diff as a base and continued the hunt. Paradoxically the dependencies are too new, so I came up with this

```diff
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e7ee0a7a1a..c5efd2c70f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4023,7 +4023,37 @@ in {
 
   matrix-client = callPackage ../development/python-modules/matrix-client { };
 
-  matrix-nio = callPackage ../development/python-modules/matrix-nio { };
+  matrix-nio = callPackage ../development/python-modules/matrix-nio {
+    aiofiles = self.aiofiles.overridePythonAttrs (old: rec {
+      version = "0.4.0";
+      src = old.src.override {
+        inherit version;
+        sha256 = "sha256-Ah6gujFKhgJ8Fm7MS0wH8tQPwPSzqVDRhooPJXHCu+4=";
+      };
+    });
+    h11 = self.h11.overridePythonAttrs (old: rec {
+      version = "0.9.0";
+      src = old.src.override {
+        inherit version;
+        sha256 = "sha256-M9S8p74PoDn06E1QqwBTEEflPW7o/7yDUB6mAsFpyuE=";
+      };
+    });
+    h2 = (self.h2.overridePythonAttrs (old: rec {
+      version = "3.2.0";
+      src = old.src.override {
+        inherit version;
+        sha256 = "sha256-h19B69byxEeBJZAFsVf67RpQMd865ap7y0YopsB4LxQ=";
+      };
+    })).override {
+      hpack = self.hpack.overridePythonAttrs (old: rec {
+        version = "3.0.0";
+        src = old.src.override {
+          inherit version;
+          sha256 = "sha256-juycH0v640CKPzBQAmH35qZZEtwThSbqBU+a2YiS6dI=";
+        };
+      });
+    };
+  };
 
   mautrix = callPackage ../development/python-modules/mautrix { };
 
```

I don't know Nix/nixpkgs enough. matrix-nio's dependency h2, when downgraded, requires a downgraded hpack. I tried it with the override call, but it doesn't work. How do I override a dependency of a dependency?
