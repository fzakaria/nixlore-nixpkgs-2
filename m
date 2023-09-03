From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sun, 03 Sep 2023 23:36:00 +0000
Message-ID: <247245.c1704435867@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1704435867
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This revert did break musl build for me, I see this.
> 
> I'm getting this error when building pydantic with crosssystem set to musl, and arrived to this PR by bisecting:
> 
> ```
> ┃ error: output '/nix/store/bi0795dnsdbib2jqpc9hx16mn68sny36-python3.11-pydantic-1.10.12-x86_64-unknown-linux-musl' is not allowed to refer to the following paths:
> ┃          /nix/store/b5w9gndxsm7gakddgl6f2ma6lk8x8ivf-python3-3.11.4
> ```


~can't repro with `pkgsMusl.python310Packages.pydantic` and `pkgsMusl.python311Packages.pydantic` fails at flit-core~

was able to repro with p311 and
```diff
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 3886ae04e492..b35d82d31dc5 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -204,8 +204,7 @@ let
       overlays = [ (self': super': {
         pkgsMusl = super';
       })] ++ overlays;
-      ${if stdenv.hostPlatform == stdenv.buildPlatform
-        then "localSystem" else "crossSystem"} = {
+        crossSystem = {
         parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
       };
     } else throw "Musl libc only supports 64-bit Linux systems.";
```
