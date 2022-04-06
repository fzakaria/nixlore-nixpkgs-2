From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Blackmagic Mini Panel hardware support not working
Date: Wed, 06 Apr 2022 19:47:02 +0000
Message-ID: <167389.c1090702941@nixpkgs.nixlore.dev>
In-Reply-To: <167389@nixpkgs.nixlore.dev>
References: <167389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167389#issuecomment-1090702941
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to me like it should be the solution:

```diff
diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 5a3e76ffcaf..ca4f07d0165 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -108,7 +108,8 @@ let
         mkdir -p $out
         appimage-run ./DaVinci_Resolve_${version}_Linux.run -i -y -n -C $out
 
-        mkdir -p $out/{configs,DolbyVision,easyDCP,Fairlight,GPUCache,logs,Media,"Resolve Disk Database",.crashreport,.license,.LUT}
+        mkdir -p $out/{configs,DolbyVision,easyDCP,Fairlight,GPUCache,logs,Media,"Resolve Disk Database",.crashreport,.license,.LUT,libs/lib}
+        tar -zf $out/share/panels/dvpanel-framework-linux-x86_64.tgz -C $out/libs/lib -x
         runHook postInstall
       '';
 
```

but in practice it breaks the packaging by somehow preventing the usual binaries from being installed:

```
$ davinci-resolve 
/nix/store/kp8skhgi8wbisfnc2qr8hxq8g3mz3p8d-davinci-wrapper: line 3: /nix/store/bh2v86k2356vxprb9mp4rhwngbyk6xq6-davinci-resolve-17.4.3/bin/resolve: No such file or directory
```

and the reason for this is opaque to me.
