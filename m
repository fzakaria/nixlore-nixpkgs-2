From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk*: disable openjfx by default; openjfx*: add with{Media,Webkit} options
Date: Sat, 17 Dec 2022 14:28:10 +0000
Message-ID: <205059.c1356283113@nixpkgs.nixlore.dev>
In-Reply-To: <205059@nixpkgs.nixlore.dev>
References: <205059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205059#issuecomment-1356283113
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using meta.availableOn is no that nice anyway.

I can use it, however I still think we shouldn't ship an additional component by default considering that it doesn't work consistently everywhere (e.g.: `openjfx17` works in all supported Linux and Darwin arches, while `openjfx11` only works in `x86_64-linux`).

I would still prefer that we make this component optional by default, it would be more consistent and cause less issues (e.g.: if a derivation needs `openjfx11`, we can manually override and it will fail during build time for the platforms that `openjfx11` doesn't work, instead of failing at runtime as it probably happens right now).
 
> So what about GTK2 and GTK3? Do we really need both?

Doesn't seem so, I will remove it or make it optional: https://bugs.archlinux.org/task/59904. 

Probably remove it since we are deprecating GTK2 anyway.
