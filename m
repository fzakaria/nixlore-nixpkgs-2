From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Vulkan 1.3.259 bullshittery
Date: Tue, 22 Aug 2023 16:08:27 +0000
Message-ID: <245954.c1688503665@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954#issuecomment-1688503665
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should make a script to get the refs from [config.json](https://sdk.lunarg.com/sdk/download/1.3.261.0/linux/config.json) or better, the one matching the latest version of it.

Previously, I considered joining all these projects under the same folder and attrset: https://github.com/NixOS/nixpkgs/pull/229897

There are some things which I would not redo from this PR:
- derivations versions as `vulkanVersions.vulkanRev or vulkanVersions.sdkRev`;
- and `vulkanPackages_latest`.

But I think the moving to a single directory, versioning in a single file, and the `vulkanPackages_sdk` (could be only `vulkanPackages`) are totally worth it.

And then we could add this script as an `updateScript`. In Chaotic-Nyx's `vulkanPackages_latest` I'm using a single derivation to make all the `updateScript`s there.
