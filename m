From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: 5.16 -> 5.17
Date: Sat, 26 Aug 2023 00:47:24 +0000
Message-ID: <251431.c1694087046@nixpkgs.nixlore.dev>
In-Reply-To: <251431@nixpkgs.nixlore.dev>
References: <251431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251431#issuecomment-1694087046
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should add the following to allow Ofborg to execute `passthru.tests`
```diff
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -443,7 +443,7 @@ in {
   luks = handleTest ./luks.nix {};
   lvm2 = handleTest ./lvm2 {};
-  lxd = handleTest ./lxd {};
+  lxd = pkgs.recurseIntoAttrs (handleTest ./lxd {});
   lxd-image-server = handleTest ./lxd-image-server.nix {};
```
