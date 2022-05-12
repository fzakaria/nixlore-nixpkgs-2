From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk_3 broken build
Date: Thu, 12 May 2022 10:08:32 +0000
Message-ID: <172558.c1124808221@nixpkgs.nixlore.dev>
In-Reply-To: <172558@nixpkgs.nixlore.dev>
References: <172558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172558#issuecomment-1124808221
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue should be renamed to indicate that it's DotNet SDK that's broken. I think that gets more attention than some Azure thing.

I ran a `git bisect` and the offending commit appears to be 4f55f016f5fe90aedeaa627f629bc095f4ea2ee0 which switched the top level `icu` from `icu70 -> icu71`. Indeed, if I change the derivation for DotNet SDK it works if I then run `nix-build -A dotnet-sdk_3 .
`

```
diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 4a30107bbec..e44dd129977 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -11,7 +11,7 @@ assert builtins.elem type [ "aspnetcore" "runtime" "sdk"];
 , writeText
 , libunwind
 , openssl
-, icu
+, icu70
 , libuuid
 , zlib
 , curl
@@ -40,7 +40,7 @@ in stdenv.mkDerivation rec {
     zlib
 
     curl
-    icu
+    icu70
     libunwind
     libuuid
     openssl
```

I'm not sure if this is something that should be committed or if there are issues with using a different `icu` lib.
