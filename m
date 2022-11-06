From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Sun, 06 Nov 2022 18:22:42 +0000
Message-ID: <199851.c1304862967@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1304862967
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is a POC to evaluate what it's like to live without QuickLisp.

I didn't put this in the rationale but maybe I should: I did some digging into quicklisp before going down this road, and realized that QuickLisp:

- doesn't use SSL
- doesn't offer SHA
- Offers MD5 but doesn't actually ever check that, afai can tell¹
- All depends on 1 man (pretty crucial bus factor)
- Is upgraded at Zach's behest, not when the community thinks it's best
- Adding new packages: again, all at Zach's discretion

It led me down a rabbit hole where I realized that QuickLisp is a solution to a world of Common Lisp without Nix. Nix itself is a better quicklisp, and it's worth seeing what it looks like to embrace that.

While Googling this I came across this Hacker News comment that put me on to this thinking: https://news.ycombinator.com/item?id=13097333

Note from that thread:

>  I hope to improve the documentation and security of Quicklisp in the next few months. It will depend on funding.

— Zach, Dec 2016

Almost 6 years later: still HTTP, still MD5, and that's assuming the hashes are even checked.

The main benefit of QuickLisp is "just list your dependencies and you are good to go." But Nix offers the same.

Not to cast any shade on Zach! I met him personally and he was the loveliest person you could imagine him to be. You pretty much have to be, to volunteer this much time to the community. I'm very grateful, this isn't a protest against QuickLisp. Just an acknowledgement that Nix is a solution to the same problem, worth exploring.

---

¹  Please don't pin me on this, I would want to confirm with Zach before committing libel :). I looked around the QL codebase and didn't find any MD5 verification. The clearest hint I have that no hashes are checked is that afaik, he'd need to include an MD5 hash implementation in quicklisp for bootstrapping, and I haven't seen one. And regardless, if at least the manifests included sha256 it wouldn't matter what QL did as we could check it in Nix. But there's only an MD5 in there.
