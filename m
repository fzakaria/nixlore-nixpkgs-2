From: "vkryachko" <vkryachko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't require ellipsis in NixOS module definitions.
Date: Thu, 28 Mar 2024 13:13:24 +0000
Message-ID: <254212.c2025157031@nixpkgs.nixlore.dev>
In-Reply-To: <254212@nixpkgs.nixlore.dev>
References: <254212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254212#issuecomment-2025157031
X-GitHub-Login: vkryachko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is a breaking change

Actually, it is likely not abreaking change after all.

I did some archeology on the module system source code and stumbled upon this PR https://github.com/NixOS/nixpkgs/pull/6794 

Its description states the following

> Explicit argument of modules: Due to the strictness of the deconstruction of attribute set, modules arguments are computed in a way which is similar to the callPackage function. This implies that one cannot write a module which expects any argument custom argument — other than config, lib and options — which is not explicitly named.

I've done some testing and this appears to be still the case, i.e. any custom args that I don't mention in the formals, does not appear in `@args`.

So if that's accurate, we can improve ergonomics of writing modules at a very low cost

@roberth wdyt? does the fact that it appears backwards compatible, change anything for you?
