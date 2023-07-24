From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Mon, 24 Jul 2023 04:17:30 +0000
Message-ID: <242666.c1647173859@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1647173859
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be, the same way we can currently build container images on darwin by using a linux package set. Not sure if that pattern fits the use cases you have in mind but at least it's possible, and we can add helper functions around it to make it more ergonomic.

Here is an example of what I have in mind: Wine is built with the 10.12 SDK. It depends on MoltenVK, which is built with the 11.0 SDK. MoltenVK is a `builtInput`. Would that change under this scheme?

> Yeah, something like that. I'm not sure about the specifics, it looks like they're the wrong way around, but maybe if we add `darwinVersion` in addition to `darwinMinVersion` it would be clearer. This brings up an interesting question, what version of the sdk should be provided at runtime if the two don't match? The min version / version distinction only really makes sense for macOS without nix, since the package and the runtime sdk are decoupled.

As I understand it, the host is what uses the dylibs, which for MoltenVK can be as old as 10.11. The build environment would need to be 13.3. I went with `targetPlatform` because I wasn’t sure how using `buildPlatform` would interact with cross-compilation from non-Darwin systems, which is something we’d like to support eventually.

Regarding `darwinVersion`, that already exists. `darwinSdkVersion` specifies the SDK version. `darwinMinVersion` is the deployment target. If MoltenVK didn’t already hardcode the deployment target in its Xcode project, it should be set `darwinMinVersion` in the stdenv to 10.11 to reflect that it builds dylibs that should run on 10.11 systems.

Currently, not many packages bother to change the minimum version. mongodb-6_0 does (setting it to 10.14), and I have a patch in my queue to have pybind11 set it to 10.13 to silence (arguably bogus) checks clang 16 does when using aligned allocations. It’s currently set on x86_64-darwin to 10.12 to reflect the fact that’s the default SDK and target version.
