From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Tue, 23 Feb 2021 02:01:03 +0000
Message-ID: <112928.c783809588@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-783809588
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I was think about adding a `reproducibleBuild ? true` parameter to the gcc closure along with an assert like
```
# profiledCompiler builds inject non-determisn in the builds. If turned on, we can't provide reproducible builds anymore
assert reproducibleBuild -> profiledCompiler == false;
```
Just to ensure what the intention of the user of the closure is.
