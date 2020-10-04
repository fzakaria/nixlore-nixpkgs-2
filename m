From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Theano: set NIX_ENFORCE_PURITY=0 for invocation of wrapped compiler
Date: Sun, 04 Oct 2020 15:39:38 +0000
Message-ID: <99516.c703273410@nixpkgs.nixlore.dev>
In-Reply-To: <99516@nixpkgs.nixlore.dev>
References: <99516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99516#issuecomment-703273410
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm proposing this PR because it _isn't_ fixed. Theano on `master` will build fine, but as soon as you try to import it, it will give the same error. Do try it.

In particular this means that `import theano` will fail when done from inside a sandbox, so the `pythonImportsCheck` added here would otherwise fail and it also causes the tests of downstream packages such as `pymc3` to fail.
