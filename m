From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to craft an environment with overridden glibc
Date: Thu, 12 Aug 2021 21:27:00 +0000
Message-ID: <129595.c897979569@nixpkgs.nixlore.dev>
In-Reply-To: <129595@nixpkgs.nixlore.dev>
References: <129595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129595#issuecomment-897979569
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that gcc automatically prepends the header search path with the sysroot:
```
echo | gcc -E -Wp,-v -
```
Luckily gcc ignores directories that don't exists, so you can add `-isysroot nowhere` to `NIX_CFLAGS_COMPILE`.
I'm not sure whether it's save to do that though.
