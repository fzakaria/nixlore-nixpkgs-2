From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove -march=native
Date: Thu, 24 Nov 2022 15:06:14 +0000
Message-ID: <202687.c1326569422@nixpkgs.nixlore.dev>
In-Reply-To: <202687@nixpkgs.nixlore.dev>
References: <202687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202687#issuecomment-1326569422
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > -march=native breaks purity, so let's remove it.
> 
> Not only that, the generated code will expect everybody that downloads it from caches to have the same processor as the builder, we don't use server's CPUs, so probably it makes performance even worse.

From a performance stand point `-march=native` may increase performance even considering that Hydra != host machine, because we use very conservative options right now: https://github.com/NixOS/nixpkgs/pull/202526/files#diff-e32d2e727a496a1da28a670f938cf5b76322be57c4f86b1d5a6f29eb2c5dead6

But of course, it is impossible to know since it would need tests.
