From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 21 Apr 2021 14:49:16 +0000
Message-ID: <117881.c824122464@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-824122464
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela: I think the reason why you get to that error is that you probably do not have the [sandbox enabled](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-tested-with-sandbox), it is disabled by default on user machines. Spotting that shared library issue is really nice though, we may need a patch akin to what I did for other shared libraries for v1.6.0 – odd that it is for `libfortran` though…

@7c6f434c: Thank you for knocking a bit of wisdom into me about things not being binary. A recovering perfectionist needs to hear that. The v1.0.5 rewrite should be a strict improvement as the current version in the tree is marked as insecure since last summer due to libgit2. I have restored v1.5.4, adapted the rest, rebased, and pushed. Given this, I think it is safe to merge and we can then start unbreaking v1.6.0 across OS;es and architectures, as I feel not having anything merged makes smaller incremental contributions much more difficult.

**Edit:** Forgot to finish that first paragraph.
