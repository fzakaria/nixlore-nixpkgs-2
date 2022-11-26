From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sat, 26 Nov 2022 08:06:02 +0000
Message-ID: <201798.c1328002498@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1328002498
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As someone who has its sleeves really deep into nixpkgs python ecosystem the merged solution here is not acceptable from the view of python packages. If something is broken from the python side because of the non standard vendoring here then you are most likely out of luck and need to solve it yourself.

OK, I might have been wrong here, but &mdash; my understanding here was that generally it's *ok* if Python code is vendored from upstream to some extent, but it *can't* be exposed as any sort of package for downstream Python package consumers; i.e. you shouldn't be able to import `sapling` as a `propagatedBuildInput` into a python package (since it would then propagate its vendored packages into downstream consumers, which could cause conflicts.) You can't have two versions of one package, in other words.

But Sapling is not a python package, really, it's an application *written in python* which depends on a fixed set of Python dependencies, which we do not have, but nothing more than that. The problem I had with the previous version was hardcoding tons of stuff that would need to be tediously updated. The fact that they pick some specific dependencies is otherwise not a big deal, IMO.

Another way of putting it is like this &mdash; if they instead simply checked all the "python dependencies" into a directory under `vendor/` in their subtree, we wouldn't even be having this discussion I suspect because the download code path wouldn't have needed to be written and wouldn't have cropped up in the code review path. But these aren't really very different (auto-downloading the deps from a schema vs just letting upstream check them in directly is, in the end, a distinction without a difference, unless I'm missing something huge, which is possible.)

However, in a twist of fate, it *is* a python package in the sense it also contains a `sapling` egg and it's exposed under `$out/lib/python3.10/site-packages/...`, so in theory it could be imported from a downstream consumer. This is problematic (e.g. a tool might want to call `sl` but also use `python310.foobar`, while `sl` itself needs some other version of `foobar`), but I'm not sure it's inherent; we could modify sapling or the derivation to otherwise handle that. (But consider that again this isn't exposed *through* pythonPackages, only through `all-packages.nix` because again, it can't work with just any Python; Python is simply an implementation detail, and in fact Python 3.10 is required right now, I think.)

I might not understand all the specific criteria the maintainers of the Python infrastructure have, though. Presumably it's somewhere in-between "duplicate every dependency willy nilly" &mdash; which would be bad &mdash; vs "literally never duplicate anything ever in history even if it's inside something that isn't really Python package" &mdash; which, I mean, if we can't leverage one of the actual major benefits of Nix existing, we might as well just give up.

We might want to discuss this in another issue or a revert PR if you're willing to file it, since this one is getting pretty long in the tooth.
