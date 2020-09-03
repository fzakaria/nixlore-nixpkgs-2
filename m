From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Thu, 03 Sep 2020 16:06:03 +0000
Message-ID: <94862.c686594866@nixpkgs.nixlore.dev>
In-Reply-To: <94862@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#issuecomment-686594866
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freeformType` shouldn't be within the option definitions, so do this to fix it:
```patch
diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
index 97f4c03944f..4a32cc27213 100644
--- a/nixos/modules/services/logging/packetbeat.nix
+++ b/nixos/modules/services/logging/packetbeat.nix
@@ -35,8 +35,8 @@ in
 
       settings = mkOption {
         type = types.submodule {
+          freeformType = format.type;
           options = {
-            freeformType = format.type;
             name = mkOption {
               type = types.str;
               default = "packetbeat";
```

You also need to rebase your PR on master again, because in the current version `freeformType` isn't implemented yet
