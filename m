From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] SuperSlicer 2.4.58.5 and SuperSlicer 2.5.59.2
Date: Wed, 12 Apr 2023 13:22:38 +0000
Message-ID: <225817.c1505270512@nixpkgs.nixlore.dev>
In-Reply-To: <225817@nixpkgs.nixlore.dev>
References: <225817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225817#issuecomment-1505270512
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status:
* `x86_64-linux`: Compiles and runs fine
* `aarch64-linux`: Intermittent OfBorg failures for super-slicer that look like memory exhaustion (`g++: fatal error: Killed signal terminated program cc1plus`) - these are probably caused by the very high number of `NIX_BUILD_CORES` (`-j80` according to the logs). In theory we could disable parallel building on aarch64-linux, but I don't think this is really necessary.
* `x86_64-darwin`: Compiling OpenVDB fails because TBB 2021.8 makes use of an aligned allocation feature not present in the default macOS SDK. I'm currently investigating how to fix this the best way. In theory it's enough to use `darwin.apple_sdk_11_0.callPackage` for OpenVDB, but this issue theoretically affects all packages using TBB 2021.8 on Darwin. My current theory is that all packages using `tbb_2021_8` should use `darwin.apple_sdk_11_0`. I'm currently testing whether the Apple SDK override is transitive, as that would be the best solution IMO.
* `aarch64-darwin`: Also compiles fine, which is actually surprising since I'd have thought the Apple SDK issue should also affect `aarch64-linux`
