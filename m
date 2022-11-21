From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 20:22:13 +0000
Message-ID: <195606.c1322597986@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1322597986
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @GeopJr for pushing this. I was interested in adding devenv support for Crystal and improving the current state of crystal in nixpkg is very needed for that. 🙇‍♂️ 

I noticed in the opening comment you said

> Disabled aarch64-linux as 1.5 is [not yet available](https://dev.alpinelinux.org/archive/crystal/)

Since 28-Oct 1.5.1 packages are available in that location. If I understand the changes in the PR correctly the comment is outdated but 1.6.x package should be available in aarch64-linux, am I right?

---

On a bigger picture, I wonder what do you think of simplifying how crystal compiler is built to avoid huge chains of crystal_1.0 -> crystal_1.1 -> crystal_1.2 -> ... etc.

Since crystal is bootstrapped it is tempting and it should work that dependency, but things can stop working as the underlying platform is a moving target. The simply rule is that the previous crystal minor version should be able to compile the next compiler. You might be able to skip some, but in general I was thinking of following some recipe for bringing crystal up to date in future releases.

1. Declare the previous crystal binary for all platforms
2. Build crystal compiler from (1) + the patches to make it play nice within Nix

So there are no chains of dependencies. Do you see any downside for this?
