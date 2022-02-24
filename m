From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Thu, 24 Feb 2022 07:15:34 +0000
Message-ID: <160876.c1049560736@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1049560736
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Foundation # +5 errors
# CoreFoundation # No difference
# Cocoa # +15 errors
# CoreServices # No difference
Libsystem # -1 error less
# IOSurface # No difference
# Security # No difference
# CoreServices # No difference
# libiconv # No difference
# AppKit # +5 errors
# libdispatch # No difference
```
Errors:
```objc

warning: In file included from objc/notify.m:1:
warning: objc/notify.h:1:9:
             fatal error: 'Cocoa/Cocoa.h' file not found
warning: #import <Cocoa/Cocoa.h>

warning: While building module 'CoreServices' imported from objc/notify.h:2:
warning: In file included from <module-includes>:1:
warning: $NIX_CoreServices/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:19:10: 
          fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>

warning: While building module 'CoreServices' imported from objc/notify.h:2:
warning: While building module 'DiskArbitration' imported from 
$NIX_CoreServices/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/File
s.h:56:
warning: In file included from <module-includes>:1:
warning: $NIX_DiskArbitration/Library/Frameworks/DiskArbitration.framework/Headers/DiskArbitration.h:27:10: 
      fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>

warning: While building module 'CoreServices' imported from objc/notify.h:2:
warning: While building module 'DiskArbitration' imported from 
       $NIX_CoreServices/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/File
s.h:56:
warning: While building module 'IOKit' imported from $NIX_DiskArbitration/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h:28:
warning: In file included from <module-includes>:4:
warning: $NIX_IOKit/Library/Frameworks/IOKit.framework/Headers/IOCFBundle.h:26:10: 
          fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>

warning: While building module 'CoreServices' imported from objc/notify.h:2:
warning: While building module 'CFNetwork' imported from $NIX_CoreServices/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:31:
warning: In file included from <module-includes>:1:
warning: $NIX_CFNetwork/Library/Frameworks/CFNetwork.framework/Headers/CFNetwork.h:18:10: 
           fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CoreFoundation.h>

warning: While building module 'CoreServices' imported from objc/notify.h:2:
warning: While building module 'Security' imported from 
    $NIX_CoreServices/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityB
ase.h:23:
warning: In file included from <module-includes>:1:
warning: In file included from $NIX_Security/Library/Frameworks/Security.framework/Headers/Security.h:27:
warning: $NIX_Security/Library/Frameworks/Security.framework/Headers/SecBase.h:28:10: 
               fatal error: could not build module 'CoreFoundation'
warning: #include <CoreFoundation/CFBase.h>

warning: While building module 'CoreServices' imported from objc/notify.h:2:
warning: While building module 'Security' imported from 
    $NIX_CoreServices/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityB
ase.h:23:
warning: While building module 'XPC' imported from $NIX_Security/Library/Frameworks/Security.framework/Headers/SecCode.h:35:
warning: $NIX_LIBOBJC/include/objc/module.modulemap:1:8: 
           error: redefinition of module 'ObjectiveC'
warning: module ObjectiveC [system] [extern_c] {
warning: /nix/store/s08r4iph68fdhvlc9fpniq1xi5k02w97-libobjc-11.0.0/include/objc/module.modulemap:1:8: 
           note: previously defined here

7 errors generated:
```
- 'Cocoa/Cocoa.h' file not found
- could not build module 'CoreFoundation'
- could not build module 'CoreFoundation'
- could not build module 'CoreFoundation'
- could not build module 'CoreFoundation'
- could not build module 'CoreFoundation'
- redefinition of module 'ObjectiveC'

🤔
