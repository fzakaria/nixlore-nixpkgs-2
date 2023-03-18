From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: Apply Darwin specific patch only on Darwin
Date: Sat, 18 Mar 2023 18:01:05 +0000
Message-ID: <220962.c1474933189@nixpkgs.nixlore.dev>
In-Reply-To: <220962@nixpkgs.nixlore.dev>
References: <220962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220962#issuecomment-1474933189
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, conditional patches are very hard to maintain: attempt to apply a common patch will have a chance to fail to apply on darwin only.

I would suggest fixing the patch to make things work. The patch is structured in a way that it should be reasonably portable. It should also be useful for experimental *bsd targets, not just darwin.

I did not quite catch how https://github.com/NixOS/nixpkgs/pull/220891 relates to this PR. Does this revert fix something?
