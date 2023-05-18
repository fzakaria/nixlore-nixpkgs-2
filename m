From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: manual-config: use a non-random path for $buildRoot
Date: Thu, 18 May 2023 14:44:24 +0000
Message-ID: <232508.c1553172610@nixpkgs.nixlore.dev>
In-Reply-To: <232508@nixpkgs.nixlore.dev>
References: <232508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232508#issuecomment-1553172610
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in this case the output doesn't actually contain references to the build dir, I think. What happens is:

- The VDSO ELFs get built with debug info, which contains some references to the build dir.
- At the time the toolchain generates the ELF, the build ID is generated based on a hash of the contents, which at that time contain references to the build dir.
- But then those references get stripped out. So in the end the only diff and unreproducibility that remains are the 20 bytes build ID hashes.

If you can find a working fix that keeps the randomized build path I'm all for it, but I don't really have the time to dig into it that much, and I also don't believe we should block this PR while waiting for a "more proper" (arguably) fix.
