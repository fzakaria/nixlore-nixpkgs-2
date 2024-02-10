From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages runs emacs with invocation-directory of nested package
Date: Sat, 10 Feb 2024 14:33:33 +0000
Message-ID: <145302.c1937021531@nixpkgs.nixlore.dev>
In-Reply-To: <145302@nixpkgs.nixlore.dev>
References: <145302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145302#issuecomment-1937021531
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioning Emacs maintainers for input before I open a pull request to fix this: @AndersonTorres @adisbladis @atemu @jwiegley @lovek323 @matthewbauer

I'm working on a [reproducible example](https://github.com/jcf/home-manager-restart-emacs) of this issue to ease testing, and I think I know what's causing the problem — while the `runCommand` call has `-with-packages` added, the `prog` substitution doesn't.

Would a pull request that applies the with-packages rename in both places solve this problem? If so, I'll work on something along those lines this weekend.

---

**Update**: I've tested my hypothesis locally, and it doesn't fix the problem. Executing the original Emacs derivation (sans with-packages suffix) is the desired behaviour. If, instead, you execute the with-packages version, Emacs never finishes launching.

Back to the drawing board!
