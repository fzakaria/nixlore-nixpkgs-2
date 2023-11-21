From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swift package error
Date: Tue, 21 Nov 2023 23:21:53 +0000
Message-ID: <243681.c1821851616@nixpkgs.nixlore.dev>
In-Reply-To: <243681@nixpkgs.nixlore.dev>
References: <243681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243681#issuecomment-1821851616
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the specified nixpkgs:
```shell
airstation:~ nix-instantiate --eval '<nixpkgs>' --attr lib.version
"23.11pre550945.f1f62c94f613"
```
this broken shell:
```shell
airstation:~ ic$ nix-shell -p swift

[nix-shell:~]$ swift build
/nix/store/sccf314q4yfs2n7669qjqicg9hcmxr55-swift-wrapper-5.8/bin/swift: line 33: exec: swift-build: not found
```
is fixable by adding `swiftPackages.swiftpm`:
```shell
airstation:~ ic$ nix-shell -p swift swiftPackages.swiftpm

[nix-shell:~]$ swift build
error: Could not find Package.swift in this directory or any of its parent directories.
```
