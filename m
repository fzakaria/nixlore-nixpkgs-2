From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Tue, 25 Jul 2023 12:22:34 +0000
Message-ID: <243777.c1649735845@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1649735845
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Vulkan-nixpkgs-side, I previously proposed we “versioning” it, in at least `_sdk` and `_latest`: https://github.com/NixOS/nixpkgs/pull/229897. It's easier to update every other package in nixpkgs (one goes through staging, the other directly to master), and we have a fallback in case the latest is borked.

I have a simpler solution in chaotic's nyx nowadays: [vulkan-versioned](https://github.com/chaotic-cx/nyx/tree/main/pkgs/vulkan-versioned). But I still would prefer all of them in one directory in nixpkgs to help bumping.

---

On Yuzu-EA-side, we should update Yuzu in separated PRs, always. Yuzu non-ea still depends on 1.3.256, and we can safely update. Meanwhile, the EA **it's updated multiple times during the same day**, includes **non-merged poorly reviewed PRs**. Occasionally, EA doesn't even work, e.g., in 3770 they pushed a requirement on QRegExpValidator which doesn't exist in Qt6 and trashed that build (and two tags following it).
