From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improved submodule `name` passing
Date: Sat, 10 Oct 2020 08:47:01 +0000
Message-ID: <97378.r506079063@nixpkgs.nixlore.dev>
In-Reply-To: <97378@nixpkgs.nixlore.dev>
References: <97378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378#pullrequestreview-506079063
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to read modules where information like `name` is passed down into submodules via the lexical scope, so I don't think we should recommend using this with list indexing operations like ~`elemAt`~. I had to look that one up; don't think I've used it before and for good reason. List indexes have no meaning by themselves and can always be avoided by using high-level list operations like `concatMap` and whatnot, unless you're not _managing configuration_ but _implementing clever algorithms_ which is an entirely separate domain for which the module system is unfit. /rant

tl;dr name things, don't number things. Simple lexical scoping is one of the nicest things in functional programming, so let's use it.

Still I think this feature could be useful for some generic purpose. Did you have something like that in mind?
