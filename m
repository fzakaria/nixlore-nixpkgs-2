From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Small optimization
Date: Wed, 14 Sep 2022 12:06:19 +0000
Message-ID: <121875.c1246666156@nixpkgs.nixlore.dev>
In-Reply-To: <121875@nixpkgs.nixlore.dev>
References: <121875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121875#issuecomment-1246666156
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Weathercold The problem is `_module.args`, which we can't know before calling all modules, resulting in infinite recursion. That's why we rely on `functionArgs` introspection to always supply arguments for all parameters, each of which can be evaluated later, but may throw.

To support Nixlang default arguments we _might_ be able to add a new Nixlang primitive to access the default arguments as a function in such a way that we can add another `or` to https://github.com/NixOS/nixpkgs/blob/4f293b20a8572b8f3db6bd433b21d37be59e54e6/lib/modules.nix#L469
Default arguments can reference other parameters, making this quite tricky. Rather than returning the default arguments as a function, I think we'll need a function that allows to inject an extra function into the defaults fixpoint.
