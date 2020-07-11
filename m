From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Sat, 11 Jul 2020 13:52:24 +0000
Message-ID: <91422.c657065964@nixpkgs.nixlore.dev>
In-Reply-To: <91422@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#issuecomment-657065964
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes we can do
```
makeFlagsArray+=("PKG_CONFIG=$PKG_CONFIG")
```
in `preBuild` or something.

------

@betaboon If he can forward his reply to the list, I'll be happy to respond directly.

Basically the issue is while `?=` in makefiles *is* somewhat rare, most packages have a configure script which *does* silently consume environment variables, so the effect is the same. I would also point out that while nobody likes environment variables, the fact is it is the standard for distros to communicate information to tons of build systems. Meson (e.g. see https://mesonbuild.com/Reference-tables.html#compiler-and-linker-flag-environment-variables) is a good example of grudgingly supporting environment variables just for this reason.
