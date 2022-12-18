From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg segfaulting on login (after greeter) with nvidia drivers
Date: Sun, 18 Dec 2022 05:29:05 +0000
Message-ID: <206663.c1356677723@nixpkgs.nixlore.dev>
In-Reply-To: <206663@nixpkgs.nixlore.dev>
References: <206663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206663#issuecomment-1356677723
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying this overlay to see if it helps:
```
  nixpkgs.overlays = [ (final: prev: {
    xorg = prev.xorg.overrideScope (xfinal: xprev: {
      xorgserver = xprev.xorgserver.overrideAttrs (oldAttrs: {
	patches = oldAttrs.patches or [] ++ [ (builtins.toFile "xserver-segfault-fix.patch" ''                                                                                                                      
diff --git a/present/present_scmd.c b/present/present_scmd.c                                                                                                                                                        
index da836ea6b..239055bc1 100644                                                                                                                                                                                   
--- a/present/present_scmd.c                                                                                                                                                                                        
+++ b/present/present_scmd.c                                                                                                                                                                                        
@@ -158,6 +158,9 @@ present_scmd_get_crtc(present_screen_priv_ptr screen_priv, WindowPtr window)                                                                                                                    
     if (!screen_priv->info)                                                                                                                                                                                        
         return NULL;                                                                                                                                                                                               
                                                                                                                                                                                                                    
+    if (!screen_priv->info->get_crtc)                                                                                                                                                                              
+        return NULL;                                                                                                                                                                                               
+                                                                                                                                                                                                                   
     return (*screen_priv->info->get_crtc)(window);                                                                                                                                                                 
 }                                                                                                                                                                                                                  
                                                                                                                                                                                                                    
@@ -196,6 +199,9 @@ present_flush(WindowPtr window)                                                                                                                                                                 
     if (!screen_priv->info)                                                                                                                                                                                        
         return;                                                                                                                                                                                                    
                                                                                                                                                                                                                    
+    if (!screen_priv->info->flush)                                                                                                                                                                                 
+        return;                                                                                                                                                                                                    
+                                                                                                                                                                                                                   
     (*screen_priv->info->flush) (window);                                                                                                                                                                          
 }                                                                                                                                                                                                                  
'') ];  
      });
    });
  }) ];
```
The patch is from the gitlab issue mentioned above.

The rebuild is going to take a while, though (webkitgtk >.<), so I'm going to bed. I'll see how it goes in the morning.
