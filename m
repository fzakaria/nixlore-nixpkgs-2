From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Wed, 21 Dec 2022 11:31:01 +0000
Message-ID: <206949.c1361199574@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1361199574
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My next concern would be using the full egg repository instead of fetchegg. Won't this cause all the egg derivations to change any time any one of them is updated? It seems like we could get the same end result by writing out fetchegg derivations for everything.

Yes, now that you are saying it, I am not too happy with its current state as well. It would cause too many unnecessary rebuilds. Let me change it to a `fetchegg` based approach for each egg.

However, I am a bit troubled by the fact that `fetchegg` uses `chicken-install -r` for its job. Upstream officially supports fetching the eggs via http directly https://wiki.call-cc.org/how-to-obtain-the-source-code-of-eggs#using-any-http-client . Would it be okay to convert `fetchegg` to a specialized version of `fetchzip` ?
