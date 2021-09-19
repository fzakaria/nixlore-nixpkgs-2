From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 19 Sep 2021 08:54:50 +0000
Message-ID: <126289.c922439345@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-922439345
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check with this patch:
```diff
diff --git a/nixos/tests/netdata.nix b/nixos/tests/netdata.nix
index 0f26630da9d..b4b40d1941d 100644
--- a/nixos/tests/netdata.nix
+++ b/nixos/tests/netdata.nix
@@ -10,6 +10,15 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     netdata =
       { pkgs, ... }:
         {
+          nixpkgs.overlays = [
+            (self: super: {
+              netdata = super.netdata.override {
+                withIpmi = false;
+                withDebug = false;
+              };
+            })
+          ];
+
           environment.systemPackages = with pkgs; [ curl jq ];
           services.netdata.enable = true;
         };

```
