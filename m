From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: fix eval
Date: Sun, 21 Aug 2022 14:31:47 +0000
Message-ID: <187678.c1221557327@nixpkgs.nixlore.dev>
In-Reply-To: <187678@nixpkgs.nixlore.dev>
References: <187678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187678#issuecomment-1221557327
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably just hides the issue and makes it harder debug actual problems. [here](https://github.com/NixOS/nixpkgs/pull/150093#issuecomment-1221456216) you say "This broke eval for node 18", but what exactly is that supposed to mean? Even without your PR here `nix-instantiate -A nodejs-18_x` works just fine.

The trace suggest you're talking about `element-desktop`. It would have been helpful if you actually said that.

Reverting d1b2156d4288ef9e0df05933426745fcc48bb86f is probably what should have been done instead. That commit most likely became unnecessary/wrong after recent changes to element.

So I suggest reverting this PR as well as d1b2156d4288ef9e0df05933426745fcc48bb86f and will do so if I don't get any more details.
