From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: don't depend on p7zip for build
Date: Sun, 14 Nov 2021 18:42:30 +0000
Message-ID: <145960.c968342947@nixpkgs.nixlore.dev>
In-Reply-To: <145960@nixpkgs.nixlore.dev>
References: <145960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145960#issuecomment-968342947
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unar` closure size seems much bigger than `p7zip` too:

```
$ nix path-info -S $(readlink -f $(which unar)) -h
/nix/store/jxjbz82yk92v0qkb9nls179wkh3cmxki-unar-1.10.7	  1.4G

$ nix path-info -S $(readlink -f $(which 7z)) -h
/nix/store/4wxw5dm2b7vzfhw8ha3w7jwns6vrc5rh-p7zip-17.04	 49.7M
```

It also depends on things like `GNUstep` that are more difficult to bootstrap, and it is build using `Clang` instead of `GCC`. This all makes its build graph much more complex.

So in my opinion, I think it is better to continue building `7zz` with `p7zip`.
