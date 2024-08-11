From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Sun, 11 Aug 2024 18:51:38 +0000
Message-ID: <242666.c2282854347@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-2282854347
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m working on a Darwin refactor that resolves the SDK situation. The solution ended up being that the SDK should be a normal package that can be added as an input. I have the SDKs building in this new pattern. I’m currently working on bootstrap changes and the transition away from frameworks to a single SDK for Darwin.

The Darwin libc will just be a stub libc. The SDK has a hook that sets up `DEVELOPER_DIR`. Each SDK will check and update the `DEVELOPER_DIR` if its version is higher than the one it is checking. The end result is that the stdenv can contain a default SDK (10.12 on x86_64-darwin, 11.3 on aarch64-darwin), a package can add its own (e.g., apple-sdk_12), and a dependency can propagate another one (e.g., apple-sdk_14), and the package will automatically use the 14.4 SDK that was propagated. There is only ever one SDK in a stdenv (per build/host/target).

You can see what this looks like for MoltenVK at https://github.com/reckenrode/nixpkgs/blob/darwin-sdk-refactor/pkgs/os-specific/darwin/moltenvk/default.nix. I also fixed xcbuild to pick up the SDK from the stdenv and work properly with structured attrs (so you can build configurations with spaces in their names). Ignore `resolveSDK` and `xcbuild-wip`. Those are workarounds to avoid rebuilding the stdenv while developing the new SDKs.
