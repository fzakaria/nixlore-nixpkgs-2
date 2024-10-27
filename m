From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pytorch on darwin with GPU (MPS) support
Date: Sun, 27 Oct 2024 17:20:31 +0000
Message-ID: <243868.c2440106229@nixpkgs.nixlore.dev>
In-Reply-To: <243868@nixpkgs.nixlore.dev>
References: <243868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243868#issuecomment-2440106229
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was one of my test cases. Add `apple-sdk_13` as a `buildInput`. Delete the old frameworks from `buildInputs`. That should be it.

It has to be the 13.3 SDK because MPS isn’t available in older SDKs, and the version of pytorch in nixpkgs does not build with the 14.4 (or presumably 15.0) SDK.

Edit: Apple’s [article][1] on MPS in PyTorch suggests the 12.3 SDK should work, so I could be wrong about the minimum supported SDK, but the requirements may have changed since it was posted. You can try the 12.3 SDK by adding `apple-sdk_12` instead to `buildInputs`.

> It now says SDK version is 11.3, maybe I need to change something else as well in that package, as I was trying to specify I want version 12.3

After the update, the old SDK frameworks are stubs that do nothing on their own . If you used `overrideSDK stdenv "12.3"`, you would get the 12.3 SDK, but using the old pattern is deprecated. After a tree-wide after 24.11, it will be moved to `darwin-aliases.nix` and warn on use.

[1]: https://developer.apple.com/metal/pytorch/
