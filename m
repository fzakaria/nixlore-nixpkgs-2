From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Tue, 09 Mar 2021 09:56:39 +0000
Message-ID: <115167.c793646054@nixpkgs.nixlore.dev>
In-Reply-To: <115167@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#issuecomment-793646054
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are _lots_ of warnings when `as` goes via `cctools` rather than via a wrapper that does:
> 
> ```shell
> exec clang -x assembler -integrated-as -c "$@"
> ```

I'm missing the difference here. When cctools runs clang, it seems to construct a very similar command line
- [-x assembler](https://github.com/tpoechtrager/cctools-port/blob/30518813875aed656aa7f18b6d485feee25f8f87/cctools/as/driver.c#L330-L333)
- [-integrated-as -c](https://github.com/tpoechtrager/cctools-port/blob/30518813875aed656aa7f18b6d485feee25f8f87/cctools/as/driver.c#L371-L376)

I assume this will be getting wrapped clang by looking at the path. Is unwrapped clang supported here, or is unwrapped clang too bare?

> Not sure if it's a limitation of the jobset for #105026 or a general one. If it's the latter, it sounds like a problem.

I think this is a general limit on hydra.
