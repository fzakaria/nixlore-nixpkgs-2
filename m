From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.0.2 -> 4.0.3
Date: Sat, 12 Sep 2020 09:05:34 +0000
Message-ID: <97792.c691450815@nixpkgs.nixlore.dev>
In-Reply-To: <97792@nixpkgs.nixlore.dev>
References: <97792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97792#issuecomment-691450815
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me with the following:
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91d9790fca8..3c3094c0a55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20134,11 +20134,11 @@ in

   electron-cash = libsForQt514.callPackage ../applications/misc/electron-cash { };

-  electrum = libsForQt514.callPackage ../applications/misc/electrum { };
+  electrum = libsForQt5.callPackage ../applications/misc/electrum { };

   electrum-dash = callPackage ../applications/misc/electrum/dash.nix { };

-  electrum-ltc = libsForQt514.callPackage ../applications/misc/electrum/ltc.nix { };
+  electrum-ltc = libsForQt5.callPackage ../applications/misc/electrum/ltc.nix { };

   elementary-planner = callPackage ../applications/office/elementary-planner { };

```
