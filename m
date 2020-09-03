From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Thu, 03 Sep 2020 08:51:07 +0000
Message-ID: <96479.c686350072@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-686350072
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that taking one more step along the systemd → cryptsetup → lvm2 → udev=systemd dependency cycle before breaking the chain allows the test to pass.

```diff
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17237,7 +17237,7 @@ in
   cryptsetup = callPackage ../os-specific/linux/cryptsetup {
     # cryptsetup only really needs the devmapper component of cryptsetup
     # but itself is used as a library in systemd (=udev)
-    lvm2 = lvm2.override { udev = null; };
+    lvm2 = lvm2.override { udev = udev.override { cryptsetup = null; }; };
   };
 
   cramfsprogs = callPackage ../os-specific/linux/cramfsprogs { };
```

#97002
