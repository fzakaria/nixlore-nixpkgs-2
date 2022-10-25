From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.35.1 -> 0.36.0
Date: Tue, 25 Oct 2022 12:53:29 +0000
Message-ID: <197699.c1290507694@nixpkgs.nixlore.dev>
In-Reply-To: <197699@nixpkgs.nixlore.dev>
References: <197699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197699#issuecomment-1290507694
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `npm install` step in node2nix is supposed to be an optional "check" step to ensure nothing is missing according to node2nix docs and when npmv8 started running more scripts at `npm install`, a lot of packages broke because they had questionable install scripts that had expectations node2nix didn't meet (and were generally more related to creating packages than actual building/installing)

The `npm rebuild` step should be running the `build` script (which is all the `prepare` script does), though, should it not?

(Also it's probably slightly more correct to say the real reason install scripts were ignored is that I don't know what I'm doing and was just trying to make everything in `nodePackages` work about as well as it did before just with a recent Node version. So if someone who knows more about npm than me can provide more guidance on that, I would very much appreciate assistance if I had done anything wrong)
