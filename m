From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iOS cross compilation broken
Date: Thu, 05 May 2022 18:04:29 +0000
Message-ID: <171537.c1118891443@nixpkgs.nixlore.dev>
In-Reply-To: <171537@nixpkgs.nixlore.dev>
References: <171537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171537#issuecomment-1118891443
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the workaround was working partly, but there are some issues there. Packages using C++ are not working -- somehow they do not find standard headers like `<string>`. I am trying to fix things on a more recent compilation.

I have been attemting to compile `hello`, but I've haced `cc-wrapper` to add `-v` to see what's going on. I found something interesting. In the older version that works for C libraries, I see this being passed:
```
-resource-dir /nix/store/1pf2sj7rp2wazrzb450kcpiigi8m6z82-clang-7.1.0/lib/clang/7.1.0
```
That `resource-dir` path contains a proper implementation of `stdarg.h` and other stuff. However, in the newer version, I get:
```
-resource-dir /nix/store/pxsx960inij7j6ni8rz0gvkfgmwmg0gi-clang-11.1.0/lib/clang/11.1.0
```
This path does not exist. The problem, I believe, is that the `clang` package is being used, instead of `clang.lib`. I am trying to fix this, looking everywhere in `nixpkgs` where this resource-path is added, but I can't find it. Any help?

Also ping @spease who fixed it last time...
