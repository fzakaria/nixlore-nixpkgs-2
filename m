From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 10:19:27 +0000
Message-ID: <189977.rc1022604229@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014280334@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014280334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022604229
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
> @@ -0,0 +1,59 @@
> +{ lib
> +, stdenv
> +, swift
> +, wrapperParams ? swift._wrapperParams
> +, useSwiftDriver ? true, swift-driver
> +}:
> +
> +stdenv.mkDerivation (wrapperParams // {

Good point. I think the reason it is an arg at all is because I was concerned about someone trying to use the wrapper with an overridden `swift` arg, where `swift._wrapperParams` may not be present and needs to be provided otherwise. Feels hacky, though.

It can be flipped if we handle `swiftDriver`, which is the only thing that depends on order. So we could maybe do:

```nix
stdenv.mkDerivation ({ ... } // wrapperParams // { swiftDriver = ... })
```

Though, thinking about it some more, if the intention is to use `wrapperParams` to override something in the derivation, I think there is no benefit over just using `overrideAttrs`?
