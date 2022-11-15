From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin opensource packages are no longer available
Date: Tue, 15 Nov 2022 23:19:57 +0000
Message-ID: <201348.c1316002805@nixpkgs.nixlore.dev>
In-Reply-To: <201348@nixpkgs.nixlore.dev>
References: <201348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201348#issuecomment-1316002805
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the diff I used:
```diff
modified   pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -146,7 +146,8 @@ let
       then stdenv.fetchurlBoot
       else fetchurl;
   in fetch {
-    url = "http://www.opensource.apple.com/tarballs/${pname}/${pname}-${version}.tar.gz";
+    url = "https://github.com/apple-oss-distributions/${pname}/archive/refs/tags/${pname}-${version}.tar.gz";
     inherit sha256;
   };
```
