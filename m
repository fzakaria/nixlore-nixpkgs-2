From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: allow disabling web support; disable on aarch64-darwin due to #172397
Date: Tue, 05 Jul 2022 13:20:33 +0000
Message-ID: <179924.c1175053015@nixpkgs.nixlore.dev>
In-Reply-To: <179924@nixpkgs.nixlore.dev>
References: <179924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179924#issuecomment-1175053015
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest to rather disable pyopenssl tests on darwin than this workaround here.

Do you mean removing pyopenssl from the `checkInputs` of `twisted` on aarch64-darwin? Something like this appears to work:

```diff
diff --git pkgs/development/python-modules/twisted/default.nix pkgs/development/python-modules/twisted/default.nix
index 59011ef1d64..9db5c7e3372 100644
--- pkgs/development/python-modules/twisted/default.nix
+++ pkgs/development/python-modules/twisted/default.nix
@@ -119,7 +119,7 @@ buildPythonPackage rec {
     pyhamcrest
   ]
   ++ passthru.optional-dependencies.conch
-  ++ passthru.optional-dependencies.tls;
+  ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) passthru.optional-dependencies.tls;
 
   checkPhase = ''
     export SOURCE_DATE_EPOCH=315532800
```

I can submit this as another PR, if you like that approach better?
