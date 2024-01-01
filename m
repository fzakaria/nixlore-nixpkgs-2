From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit fails to build locally on non-NixOS systems (single-user install) due to failing tests on master
Date: Mon, 01 Jan 2024 16:49:36 +0000
Message-ID: <96715.c1873397512@nixpkgs.nixlore.dev>
In-Reply-To: <96715@nixpkgs.nixlore.dev>
References: <96715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96715#issuecomment-1873397512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, the callers of `p11_test_copy_setgid` pass in `BUILDDIR` rather than `/tmp`, so it might be some other filesystem that matters.

Looks like this was actually done in https://github.com/p11-glue/p11-kit/pull/17 precisely to work around this problem.

And apparently, you also made a PR to skip the tests that need suid on nosuid file systems: https://github.com/p11-glue/p11-kit/pull/319

So I would expect this to be resolved.

Maybe @jonathanlking is experiencing a different issue?
