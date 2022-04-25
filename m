From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zookeeper: Take the same JRE we build zookeeper with by default
Date: Mon, 25 Apr 2022 15:01:21 +0000
Message-ID: <169310.r951993542@nixpkgs.nixlore.dev>
In-Reply-To: <169310@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310#pullrequestreview-951993542
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also change

```diff
-{ lib, stdenv, fetchurl, jdk11_headless, makeWrapper, nixosTests, bash, coreutils }:
+{ lib, stdenv, fetchurl, jre, makeWrapper, nixosTests, bash, coreutils }:
```

and add `jre = jdk11_headless;` to the `callPackage` arguments.
That way `zookeeper.override` won't be dependent on Nixpkgs' choice of default.
