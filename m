From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Thu, 11 Aug 2022 05:16:23 +0000
Message-ID: <185742.c1211560734@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1211560734
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finding non-Nix-specific ways for all cases is going to be difficult. We can try set a standard in some cases maybe, but that may also make it less convincing for upstream to follow.

For example, PATH is limited in use, and in the case of #181431, what we're trying to locate is libc (not really in PATH). I'm also worried that the granularity with which we split up toolchains is inherently Nix-specific. LLVM is split up in a dozen derivations or so, all installed in different locations.

(Still think this is a good idea to pursue, though)
