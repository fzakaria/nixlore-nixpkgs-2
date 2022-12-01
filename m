From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 16:26:24 +0000
Message-ID: <201859.c1334028358@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1334028358
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was mentioned in the form of openjfx11.

So you see, that is the point. I took a look and the fix looks easy (just remove `openjfx11` from the default `openjdk11` build; just set [`enableJavaFx`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/11.nix#L7) to `false`). But since we didn't put `openjdk11` explicitly in #148779 and pinged the maintainer, it was impossible to know this unless someone took a look at the code (like I did right now).

And now we are in the current situation that merging this right now will broke `openjdk11` and all packages that depend on it (even if the package doesn't need `openjfx11` at all).
