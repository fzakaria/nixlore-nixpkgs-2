From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 06:36:25 +0000
Message-ID: <172660.c1124584578@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1124584578
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes below should be enough to opt-in the opensource driver, and I'm not noticing incompatibilities apart from the obvious lack of runtime D3 support.
```
--- a/nixos/local/configuration.nix
+++ b/nixos/local/configuration.nix
@@ -149,7 +149,8 @@

   hardware = {
     nvidia = {
-      package = config.boot.kernelPackages.nvidiaPackages.stable;
+      package = config.boot.kernelPackages.nvidiaPackages.beta;
+      open = true;
       nvidiaSettings = false;
       nvidiaPersistenced = true;
       modesetting.enable = true;
```
