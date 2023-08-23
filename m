From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] miniflux: 2.0.46 -> 2.0.47
Date: Wed, 23 Aug 2023 21:29:00 +0000
Message-ID: <250948.c1690666171@nixpkgs.nixlore.dev>
In-Reply-To: <250948@nixpkgs.nixlore.dev>
References: <250948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250948#issuecomment-1690666171
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please fix:
```diff
diff --git i/pkgs/servers/miniflux/default.nix w/pkgs/servers/miniflux/default.nix
index beaa6f9de914..8f2afcb2d6d1 100644
--- i/pkgs/servers/miniflux/default.nix
+++ w/pkgs/servers/miniflux/default.nix
@@ -21,7 +21,7 @@ in buildGoModule {
   checkFlags = [ "-skip=TestClient" ]; # skip client tests as they require network access

   ldflags = [
-    "-s" "-w" "-X miniflux.app/version.Version=${version}"
+    "-s" "-w" "-X miniflux.app/v2/internal/version.Version=${version}"
   ];

   postInstall = ''

```
See https://github.com/miniflux/v2/commit/168a870c025bfef6efdeb46e166e79a16093c157
