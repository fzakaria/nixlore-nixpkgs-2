From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotify-server NixOS test fails
Date: Mon, 30 Nov 2020 22:50:10 +0000
Message-ID: <105472.c736102787@nixpkgs.nixlore.dev>
In-Reply-To: <105472@nixpkgs.nixlore.dev>
References: <105472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105472#issuecomment-736102787
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know a better solution for this than this temporary fix?

No, there isn't any other solution really apart from fixing the root cause.  Is is a problem that also occurs outside the nixos test? 

Only looked very quickly but `gotify-server` doesn't seem to have a source package anywhere except for one on AUR which does set `trimpath`. https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=gotify-server

Excluding packages that require `go` references at runtime the couple of other packages that have ~~this~~ a similar problem (except that it surfaced during the build) are caused by some sort of oddity. https://github.com/NixOS/nixpkgs/pull/102986/commits/2dc5515ac67a96a565282edfa354d3fb15a09e28 https://github.com/NixOS/nixpkgs/pull/102986/commits/6949816a26f9058b6c54e521ff509b566da0a8cb
