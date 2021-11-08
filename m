From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Mon, 08 Nov 2021 10:37:17 +0000
Message-ID: <135881.rc744597267@nixpkgs.nixlore.dev>
In-Reply-To: <135881.patch.d03a07d5a74e@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.patch.d03a07d5a74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r744597267
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -96,7 +98,7 @@ for arg; do
>          case $argfun in
>              set_*)
>                  var=${argfun#set_}
> -                eval $var=$arg
> +                eval $var="\"$arg\""

This doesn't seem necessary. If you want to make it "correct" you could use `printf %q`, but the real solution is to replace this code by something simple, like a loop that pops arguments using `shift`.
I'll ignore it for now.
