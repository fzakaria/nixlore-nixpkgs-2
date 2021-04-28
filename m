From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Wed, 28 Apr 2021 17:05:08 +0000
Message-ID: <121055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To bump the Apple SDK we need an updated bootstrap-tools for the Darwin stdenv.

###### Current status

I have added two tags on my branch. `bs1` points to the latest commit that can be built with the current bootstrap-tools, for everything after this you have to pass in this bootstrap-tools, and we need another bootstrap-tools to get `darwin.Csu` a dependency of stdenv to build, this would be tagged `bs2`. `current` points to the commit I'm currently working on, something's depending on a libunwind path it shouldn't be when trying to make-bootstrap-tools. The commits dealing with `darwin.xnu` and `darwin-stubs` are specific to the Apple SDK bump. I have a [messy build log](https://git.io/JmxTi) of this, which may help (or hinder) understanding the changes.

One big change in this branch is the bump from LLVM 7 to 11. This is because of [this build failure](https://git.io/J3T9N). I didn't really see a way forward and another part of `darwin.CF` was problematic because of LLVM 7 anyway so @LnL7 figured I might as well try bumping stdenv (and bootstrap-tools) LLVM, this was based on previous work trying to bump it to 9 #85151. If the priority is to bump only the Apple SDK (and we find an alternative solution to that build failure) it might be less time consuming to delay the LLVM bump and continue on my `apple_sdk-bump` branch.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121055
base-commit: b45f157f0321290b4f4f840b1dbd1cd8e87c57d7
