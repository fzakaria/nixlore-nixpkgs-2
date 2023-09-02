From: "chris3k" <chris3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.8 with kernel 6.4.10
Date: Sat, 02 Sep 2023 17:28:59 +0000
Message-ID: <249138.c1703895257@nixpkgs.nixlore.dev>
In-Reply-To: <249138@nixpkgs.nixlore.dev>
References: <249138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249138#issuecomment-1703895257
X-GitHub-Login: chris3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround you can add to your `configuration.nix`
```
  virtualisation.virtualbox.host.package = (pkgs.virtualbox.overrideAttrs (old: {
     patches = old.patches or [] ++ [
       ./patches/VBoxNetFlt-linux-6.4.10.patch
     ];
  }));
```
with following .patch

`$ cat ./patches/VBoxNetFlt-linux-6.4.10.patch`
```
diff --git a/src/VBox/HostDrivers/VBoxNetFlt/linux/VBoxNetFlt-linux.c b/src/VBox/HostDrivers/VBoxNetFlt/linux/VBoxNetFlt-linux.c
index 127f995..4aec33f 100644
--- a/src/VBox/HostDrivers/VBoxNetFlt/linux/VBoxNetFlt-linux.c
+++ b/src/VBox/HostDrivers/VBoxNetFlt/linux/VBoxNetFlt-linux.c
@@ -47,7 +47,7 @@
 #if RTLNX_VER_MIN(2,6,24)
 # include <linux/nsproxy.h>
 #endif
-#if RTLNX_VER_MIN(6,5,0)
+#if RTLNX_VER_MIN(6,4,10)
 # include <net/gso.h>
 #endif
 #include <linux/netdevice.h>
```
