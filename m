From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/bazarr: set timezone to fix runtime failure
Date: Fri, 04 Nov 2022 12:34:32 +0000
Message-ID: <199517.patch.4e086ca17068@nixpkgs.nixlore.dev>
In-Reply-To: <199517@nixpkgs.nixlore.dev>
References: <199517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199517/commits/4e086ca17068f95602371698077155e254728549
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref. https://github.com/morpheus65535/bazarr/issues/1983.
---
 nixos/tests/bazarr.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index 2e49c958dd00..13b27bb530c0 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -17,6 +17,9 @@ in
         listenPort = port;
       };
       nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) ["unrar"];
+      # Workaround for https://github.com/morpheus65535/bazarr/issues/1983
+      # ("Crash when running without timezone info").
+      time.timeZone = "UTC";
     };
 
   testScript = ''
