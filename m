From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Theano: set NIX_ENFORCE_PURITY=0 for invocation of wrapped compiler
Date: Sat, 17 Oct 2020 12:20:00 +0000
Message-ID: <99516.c710880139@nixpkgs.nixlore.dev>
In-Reply-To: <99516@nixpkgs.nixlore.dev>
References: <99516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99516#issuecomment-710880139
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem with respecting the user's `NIX_ENFORCE_PURITY` setting in the wrapper is it will cause failures when invoked from within another package's build, because of course, `NIX_ENFORCE_PURITY` will be set. So it will e.g. cause downstream packages' tests to fail.
