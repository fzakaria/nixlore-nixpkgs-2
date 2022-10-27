From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garage: provide multiple versions to provide an upgrade path for future major releases
Date: Thu, 27 Oct 2022 18:00:56 +0000
Message-ID: <196195.rc1007201352@nixpkgs.nixlore.dev>
In-Reply-To: <196195.patch.1db2175e7ab2@nixpkgs.nixlore.dev>
References: <196195@nixpkgs.nixlore.dev> <196195.patch.1db2175e7ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196195#discussion_r1007201352
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/garage/basic.nix b/nixos/tests/garage/basic.nix
> @@ -0,0 +1,98 @@
> +args@{ mkNode, ... }:
> +(import ../make-test-python.nix ({ pkgs, ...} : {
> +  name = "garage-basic";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ raitobezarius ];

```diff
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ raitobezarius ];
+  meta = {
+    maintainers = with pkgs.lib.maintainers; [ raitobezarius ];
```
