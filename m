From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: Can not find versions shadowed by derivations
Date: Thu, 11 Aug 2022 15:09:05 +0000
Message-ID: <184965.c1212122897@nixpkgs.nixlore.dev>
In-Reply-To: <184965@nixpkgs.nixlore.dev>
References: <184965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184965#issuecomment-1212122897
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkYarnPackage / mkYarnModules does weird things with its "workspace" "feature". It doesn't actually run `yarn install` inside the source directory with the original package.json, but creates a fake package.json and this package.json is missing the resolutions field.

This can be worked around by setting packageResolutions so that the fake package.json also contains the same resolution:
```
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index 5b7c23f7c7a..a2b5b7f788b 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -38,6 +38,9 @@ mkYarnPackage rec {
     yarnLock = src + "/yarn.lock";
     sha256 = pinData.desktopYarnHash;
   };
+  packageResolutions = {
+    "@types/node" = "16.11.38";
+  };
 
   nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.isDarwin [ desktopToDarwinBundle ];
 

```

Another workaround could be to not use mkYarnPackage, but run yarn manually inside a derivation like gitlab-assets does.
