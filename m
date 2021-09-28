From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 14:22:19 +0000
Message-ID: <139514.c929279381@nixpkgs.nixlore.dev>
In-Reply-To: <139514@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#issuecomment-929279381
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada No that is saying that in bash there is a parsing ambiguity resolved by `shopt -s extglob`, but OSH simply resolves it with a space.  `shopt -s extglob` is accepted in OSH but doesn't change any behavior.

OSH does support extglob like `[[ foo == !(pattern) ]]` (fnmatch), but right now it doesn't support `ls !(pattern)` (glob).

Lack of support for the latter isn't by design; it's just not done yet.  I think almost all usages of extglob are fnmatch, so this shouldn't be a problem.  But if it is we can almost certainly implement the glob mechanism.

I will change the doc to say that extglob is always ON.  Thanks for the feedback
