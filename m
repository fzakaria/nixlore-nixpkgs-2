From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Peertube: add aarch64-linux support
Date: Tue, 27 Dec 2022 15:44:55 +0000
Message-ID: <207982.c1366000160@nixpkgs.nixlore.dev>
In-Reply-To: <207982@nixpkgs.nixlore.dev>
References: <207982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207982#issuecomment-1366000160
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required changes:
```diff
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e577001a3ba..964427a46ba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -499,7 +499,7 @@ in {
   pdns-recursor = handleTest ./pdns-recursor.nix {};
   peerflix = handleTest ./peerflix.nix {};
   peering-manager = handleTest ./web-apps/peering-manager.nix {};
-  peertube = handleTestOn ["x86_64-linux"] ./web-apps/peertube.nix {};
+  peertube = handleTestOn ["aarch64-linux" "x86_64-linux"] ./web-apps/peertube.nix {};
   pgadmin4 = handleTest ./pgadmin4.nix {};
   pgadmin4-standalone = handleTest ./pgadmin4-standalone.nix {};
   pgjwt = handleTest ./pgjwt.nix {};

```
