From: "godalming123" <godalming123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swift package error
Date: Wed, 22 Nov 2023 16:37:35 +0000
Message-ID: <243681.c1823108346@nixpkgs.nixlore.dev>
In-Reply-To: <243681@nixpkgs.nixlore.dev>
References: <243681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243681#issuecomment-1823108346
X-GitHub-Login: godalming123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the specified nixpkgs:
> ```shell
> airstation:~ nix-instantiate --eval '<nixpkgs>' --attr lib.version
> "23.11pre550945.f1f62c94f613"
> ```
>
> this broken shell:
>
> ```shell
> airstation:~ ic$ nix-shell -p swift
> 
> [nix-shell:~]$ swift build
> /nix/store/sccf314q4yfs2n7669qjqicg9hcmxr55-swift-wrapper-5.8/bin/swift: line 33: exec: swift-build: not found
> ```
>
> is fixable by adding `swiftPackages.swiftpm`:
>
> ```shell
> airstation:~ ic$ nix-shell -p swift swiftPackages.swiftpm
> 
> [nix-shell:~]$ swift build
> error: Could not find Package.swift in this directory or any of its parent directories.
> ```
>

I haven't tested this since I just used another package manager, but I will assume that this works and close the issue.
