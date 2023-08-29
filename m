From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage: 0.8.2 -> 0.8.3
Date: Tue, 29 Aug 2023 14:00:49 +0000
Message-ID: <252142.c1697503980@nixpkgs.nixlore.dev>
In-Reply-To: <252142@nixpkgs.nixlore.dev>
References: <252142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252142#issuecomment-1697503980
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically unreleated to this bump, but pretty important nonetheless:
Could you please fix the typo in https://github.com/NixOS/nixpkgs/blob/812ccee781267a7bcf8cbd04268e1664b31a5cd6/pkgs/tools/filesystems/garage/default.nix#L60

so ofborg runs the VM tests without manually writing

@ofborg test garage

```patch
diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index b6dbe2e89846..df47d8194377 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -57,7 +57,7 @@ let
       "sqlite"
     ]);
 
-    passthru = nixosTests.garage;
+    passthru.tests = nixosTests.garage;
 
     meta = {
       description = "S3-compatible object store for small self-hosted geo-distributed deployments";
```

Thanks!
