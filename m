From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.watchdog 2.0.0 is broken on darwin
Date: Wed, 09 Jun 2021 10:32:12 +0000
Message-ID: <113777.c857582249@nixpkgs.nixlore.dev>
In-Reply-To: <113777@nixpkgs.nixlore.dev>
References: <113777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113777#issuecomment-857582249
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Here's what I tried, from a checkout of master:

  ```
  > NIXPKGS_ALLOW_BROKEN=1 nix-build --no-out-link -E 'let pkgs = import ./. {}; apple_sdk_11_0 = pkgs.callPackage pkgs/os-specific/darwin/apple-sdk-11.0 {}; in pkgs.python3Packages.watchdog.override {inherit (apple_sdk_11_0.frameworks) CoreServices; }'
  ... [Elided]
  The following paths did not match any rewrite rule
    /usr/lib/libobjc.A.dylib
  ... [Elided]
  ```
```
Errors occurred during rewrite of /nix/store/30f0jc58f542qlli3zachx2ncx17jgfa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation.tbd                                                   
Rewrite config:
Exact mappings:                                                                 
Errors occurred during rewrite of /nix/store/6dax4h9wc21h0a2h5bmqwkpyr4sgxx25-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation.tbd
Rewrite config:                                                                 
Exact mappings:                                                                 
Prefix mappings:                                                                
  - /System/Library/Frameworks/CoreFoundation.framework/ -> /nix/store/6dax4h9wc21h0a2h5bmqwkpyr4sgxx25-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/              
Required prefix: /nix/store             
Check existence of resulting paths: yes

Prefix mappings:
  - /System/Library/Frameworks/CoreFoundation.framework/ -> /nix/store/30f0jc58f542qlli3zachx2ncx17jgfa-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/CoreFoundation.framework/
Required prefix: /nix/store
Check existence of resulting paths: yes

The following paths did not match any rewrite rule
  /usr/lib/libobjc.A.dylib
The following paths did not match any rewrite rule
  /usr/lib/libobjc.A.dylib
libc++abi.dylib: terminating with uncaught exception of type rewrite_errors: Rewriting failed
libc++abi.dylib: terminating with uncaught exception of type rewrite_errors: Rewriting failed
/nix/store/vnazyva3nawmvmhsxl8d2698wqg3743l-stdenv-darwin/setup: line 1329: 4818
3 Abort trap: 6           rewrite-tbd -p /System/Library/Frameworks/CoreFoundation.framework/:$out/Library/Frameworks/CoreFoundation.framework/ -r /nix/store "$tbd"
/nix/store/vnazyva3nawmvmhsxl8d2698wqg3743l-stdenv-darwin/setup: line 1329: 4818
2 Abort trap: 6           rewrite-tbd -p /System/Library/Frameworks/CoreFoundation.framework/:$out/Library/Frameworks/CoreFoundation.framework/ -r /nix/store "$tbd"
post-installation fixup
builder for '/nix/store/y8kvzqx49krhb8mvas81y5kb8d4m5fpq-apple-framework-CoreFoundation-11.0.0.drv' failed with exit code 134
```
I suspect the problem is trying to `rewrite-tbd` with the 10.12 darwin-stubs, which could explain missing dylibs. The usual 10.12 `apple_sdk` expression explicitly depends on `darwin-stubs` but `apple_sdk_11_0` does not so I'm not able to override it. I'm not sure why this is, @thefloweringash?
