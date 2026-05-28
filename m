From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay for redistributable + relocatable packages
Date: Thu, 28 May 2026 22:24:59 +0000
Message-ID: <214832.c4568832937@nixpkgs.nixlore.dev>
In-Reply-To: <214832@nixpkgs.nixlore.dev>
References: <214832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214832#issuecomment-4568832937
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case of executables, a statically linked wrapper

I've recently added some POC-y approach to https://github.com/Mic92/wrap-buddy/pull/56 to allow creating dynamically linked executables that resolve the dynamic linker via a relative path against the launched executable. That provides the technical capability to remove absolute dynamic linker path requirement for ELFs on Linux.

That's not enough by itself, since there are scripts with absolute shebangs and such + libraries would have to consistently use $ORIGIN based RUNPATH, but that seems doable.
