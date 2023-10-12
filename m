From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supersonic: add darwin support
Date: Thu, 12 Oct 2023 13:56:26 +0000
Message-ID: <260484.c1759662902@nixpkgs.nixlore.dev>
In-Reply-To: <260484@nixpkgs.nixlore.dev>
References: <260484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260484#issuecomment-1759662902
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, using `darwin.apple_sdk.callPackage` always strikes me as kind of dodgy for a package that's not darwin-only, hence why I was wondering if there's a better way.

I would expect `stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv` to work for most of the time. Sometimes this would be more difficult, as a lot of packages get overridden in `pkgs/os-specific/darwin/apple-sdk-11.0/default.nix`.
