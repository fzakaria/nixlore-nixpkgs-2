From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] openssl: fix bin installation for static builds
Date: Tue, 20 Apr 2021 13:14:30 +0000
Message-ID: <119825.c823264215@nixpkgs.nixlore.dev>
In-Reply-To: <119825@nixpkgs.nixlore.dev>
References: <119825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119825#issuecomment-823264215
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, rebuild of darwin stdenv... that's like a week of time or something.  And the problem happens on master already.

So, what about a simple fix without non-static rebuild to master for now?  For example I now tested:
```diff
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -124,6 +124,7 @@ let
           rm "$out/lib/"*.a
       fi
 
+    '' + ''
       mkdir -p $bin
     '' + lib.optionalString (!stdenv.hostPlatform.isWindows)
       # Fix bin/c_rehash's perl interpreter line
```

EDIT: of course, we could clean it up a bit later, perhaps directly in `staging` branch.
