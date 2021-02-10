From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default = {} for submodule not respected
Date: Wed, 10 Feb 2021 11:15:57 +0000
Message-ID: <112494.c776636829@nixpkgs.nixlore.dev>
In-Reply-To: <112494@nixpkgs.nixlore.dev>
References: <112494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112494#issuecomment-776636829
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a valid solution to the problem, because then you can check existence with `hasAttr "foo" user`. I don't really care how it would be implemented, but thinking about it, adding another special `unset` type just for the module system, to taper over the fact that it produces values where none are expected, seems confusing. Adding another option `optional = true` and explaining why it's different from `default = {}` or no default, seems easier than explaining the subtle difference between no default (`not defined` exception), `null` (type error for submodules) and `unset`.

Then again, this discussion is only about trading complexity in the module system for complexity in module implementation. You can already check for `null`, `{}`, or any known value in your implementation. So my use case is satisfied, it's just that it's not obvious how  exactly to achieve it. The core of my issue is that the semantics of `default = {}` are not intuitive and not documented. Either document properly (ideally in a way that the reader will not think *"why the hell is this so weird - ah, the module system is just a tangled mess"*) or change the semantics.

> I don't think we can change the module system such that a single setting always ends up in `config` unmodified.

That change would only concern the `default` parameter. What exactly would speak against that? So far I'm still thinking *the module system is a tangled mess*, because the code is really hard to see through, and I haven't seen a high-level explanation why we can't just pass `default = {}` and get `{}` out.
