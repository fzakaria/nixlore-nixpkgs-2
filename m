From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: create /tmp in rootLayer
Date: Sun, 07 Apr 2024 18:49:48 +0000
Message-ID: <260063.c2041560278@nixpkgs.nixlore.dev>
In-Reply-To: <260063@nixpkgs.nixlore.dev>
References: <260063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260063#issuecomment-2041560278
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, dockerTools maintainer here :wave: 

Thanks to @ryota-ka's PR #301755, my attention was brought back to this PR, for which I didn't get almost any time to perform a review. I didn't see a reason to make a fuss about it back then, but - unfortunately - now I do.
See my review there, but I'll summarize:

- Adding /tmp to all images reduces security by introducing an unnecessary and undeclared capability
- `dockerTools` is first and foremost a tool, a mechanism, and not a complete solution. Opinionated code belongs in separate functions.

Unfortunately, such an interface has yet to be built, whether that's based on existing NixOS modules, or something custom.
Would you be interested in such an interface?

Would you mind for this PR to be reverted?
