From: "Xiami2012" <Xiami2012@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zookeeper: Take the same JRE we build zookeeper with by default
Date: Tue, 26 Apr 2022 10:13:09 +0000
Message-ID: <169310.c1109612234@nixpkgs.nixlore.dev>
In-Reply-To: <169310@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310#issuecomment-1109612234
X-GitHub-Login: Xiami2012
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should also change
> 
> ```diff
> -{ lib, stdenv, fetchurl, jdk11_headless, makeWrapper, nixosTests, bash, coreutils }:
> +{ lib, stdenv, fetchurl, jre, makeWrapper, nixosTests, bash, coreutils }:
> ```
> 
> and add `jre = jdk11_headless;` to the `callPackage` arguments. That way `zookeeper.override` won't be dependent on Nixpkgs' choice of default.

I found a lot `# TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731` comments in `all-packages.nix` . Seems they were replacing the `jdk` parameter with `jdk8` for packages who don't work with the latest jdk.

`zookeeper`, by [upstream document (v3.6.3)](https://zookeeper.apache.org/doc/r3.6.3/zookeeperAdmin.html#sc_requiredSoftware) , doesn't explicitly mention JDK 17 as its supporting JDK.

I have read discussion here: [Package version arguments vs. generic package arguments](https://discourse.nixos.org/t/package-version-arguments-vs-generic-package-arguments/9071)  and don't find consensus on this topic.

I don't have a strong preference on it. While for this PR, I prefer keeping it as it is. Is that ok?
