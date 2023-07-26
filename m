From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 26 Jul 2023 09:17:19 +0000
Message-ID: <245509.c1651328073@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1651328073
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. It's badly needed and if am correct even blocking us on I think updating pip otherwise.

These are indeed the right steps. Comments inline.

> 1. Rebuild `flit-core` using bootstrapped `build` and `installer`.
>
> 2. Rebuild `build` using `flit-core`, bootstrapped `build`, and bootstrapped `installer`.
> 
> 3. Rebuild `installer` using `flit-core`, `build`, and bootstrapped `installer`.

From my point of view we can have a `bootstrapped-build ` and `bootstrapped-installer` that are then used in the hooks. The `bootstrapped-*` could be build by just installing all its deps in the same store path. Dumb and simple. Of course splitting things up further is fine but I think it should be optional.

> 4. Switch to [`pypaBuildHook`](https://github.com/NixOS/nixpkgs/pull/244135/commits/0f8f70af1115230387b3850b843350e56c154347) when pyproject is the format.
> 
> 5. Introduce and switch to `pypaInstallerHook` when pyproject is the format.
> 
> 6. Deprecate format = flit (?)

This can be done independently from this work. In my opinion it is OK to not even deprecate but outright remove the functionality. It was a temporary solution that was needed many years back. Nobody should depend on this since `pyproject` was introduced.

> 7. Clean up `bootstrapped-pip`.

We should be able to remove it.

>     8. Clean up `setuptools` bootstrapping.
