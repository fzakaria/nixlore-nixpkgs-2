From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizip2 -> minizip-ng: 2.10.6 -> 3.0.7
Date: Wed, 28 Dec 2022 21:23:55 +0000
Message-ID: <205689.c1366923593@nixpkgs.nixlore.dev>
In-Reply-To: <205689@nixpkgs.nixlore.dev>
References: <205689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205689#issuecomment-1366923593
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you've basically got it except you can probably make it a bit more robust by doing:

```patch
- stdenv.mkDerivation rec {
+ stdenv.mkDerivation (finalAttrs: rec {
```

and pulling `doCheck` from `finalAttrs`:

```patch
-    "-DMZ_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
+    "-DMZ_BUILD_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"
```
