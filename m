From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: ensure ipv4 forwarding is enabled
Date: Wed, 12 May 2021 16:45:05 +0000
Message-ID: <122099.c839932634@nixpkgs.nixlore.dev>
In-Reply-To: <122099@nixpkgs.nixlore.dev>
References: <122099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122099#issuecomment-839932634
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be reverted for now then. I am thinking if the following change would be useful though (I actually have little knowledge of the internals of the options system):
```patch
diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
index e59c7a32c28..a5ee435c956 100644
--- a/nixos/modules/config/sysctl.nix
+++ b/nixos/modules/config/sysctl.nix
@@ -11,7 +11,7 @@ let
         checkType = x: isBool x || isString x || isInt x || x == null;
       in
         checkType val || (val._type or "" == "override" && checkType val.content);
-    merge = loc: defs: mergeOneOption loc (filterOverrides defs);
+    merge = loc: defs: mergeEqualOption loc (filterOverrides defs);
   };
 
 in
```
