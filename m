From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default = {} for submodule not respected
Date: Tue, 07 Dec 2021 19:40:14 +0000
Message-ID: <112494.c988213384@nixpkgs.nixlore.dev>
In-Reply-To: <112494@nixpkgs.nixlore.dev>
References: <112494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112494#issuecomment-988213384
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is anything that needs to be changed other than perhaps improving the docs. You can check for whether options are set or not using `options.foo.isDefined`, but I'd also recommend against that since you can never force an unset (unless something like `lib.mkUnset` is added, which might be the case at some point). But in general, the type of the option should be descriptive of the values it can have, including defaults and all values that influence the module.

And for submodule specifically, changing them to allow for options to not be present at all is infeasible imo, it would change the module semantics too drastically regarding laziness of option existence.
