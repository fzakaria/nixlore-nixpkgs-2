From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 09:43:36 +0000
Message-ID: <122608.r1128002594@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#pullrequestreview-1128002594
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR, I think we do need to be able to customize the layering strategy of `dockerTools`. ❤️ 

I just had a vague look at the Python code without understanding much of the context, but I didn't find it very readable. Some notes:

* We should more clearly show what the shape of the data is. `namedtuple`'s would help, or using type annotations (even if they are not checked).
* Instead of using heterogeneous collections and objects we don't know their type of and having to write generic functions that do type inspection like `as_list` or `flatten`, we can try to get objects to have a certain shape.
*  The functional programming library `toolz`, and the machinery we added on top to use combinators like `pipe` are not pulling their weight, at least within the Python codebase. We should try to use more boring Python constructs (list comprehensions, for loops etc.) and less layers to keep the barrier of entry lower.

**Much more importantly**, I also haven't investigated it a lot, but I share vaguely the same concerns as @roberth's initial comments. This approach seem too flexible for me, and I'm afraid we're introducing too high of a learning curve to our users. And I don't think there will ever be more than a handful of people who can use the DSL at all, and probably noone other than you who can maintain this codebase.

So my vote is to try to find a simpler approach. Would be great if we can evolve this into a simpler codebase and a simpler API, but it might also be too late at this point.
