From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vulkan-sdk: 1.3.239 -> 1.3.243
Date: Tue, 04 Apr 2023 03:11:57 +0000
Message-ID: <224485.c1495283964@nixpkgs.nixlore.dev>
In-Reply-To: <224485@nixpkgs.nixlore.dev>
References: <224485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224485#issuecomment-1495283964
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tell me if you would like me to create a PR.

You can do it, but my suggestions:
1. Don't push the version bumps, only the script. This way you can target master directly;
2. Instead of removing the version assertions, move them to `meta.broken` (e.g.: `broken = version != spirv-headers.version;`);
3. Add the script to `vulkan-header`'s `passthru.updateScript`. Since it's the core of the version assertions;
4. Any other review/suggestion related to the script, we can do on said PR/draft to avoid delaying this PR though staging interactions.
