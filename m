From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Add moduleType parameter
Date: Thu, 02 Dec 2021 21:19:18 +0000
Message-ID: <147000.c985009268@nixpkgs.nixlore.dev>
In-Reply-To: <147000@nixpkgs.nixlore.dev>
References: <147000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147000#issuecomment-985009268
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoa this is a highly specific use case, and strangely expressive.

:100: 

It is similar to `extendModules`, which is useful for features like NixOS specialisations and the alterations required for the NixOS docs generation to work.


> However, as the test case demonstrate, there is a high risk of infinite recursions

It is productive recursion though. This is fine as long as you're not trying to compute something over all the data, which is generally not something you do in modules anyway, except in some "data" submodules (which I dislike) and in RFC42 style settings with a freeformType (which are ok).

> if there is no override of the variant value to prevent such recursion.

You'd have to condition the `type` on a config value, which is awkward but possible. Dependent types, I guess.

> Do you have examples where this might be used?

Besides the NixOS use cases, which use the same functionality via `extendModules` primarily, I also use it in a flake where I want to provide variations of a build and test that use a different version of an important dependency.
