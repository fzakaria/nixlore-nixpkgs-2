From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Fri, 12 Nov 2021 15:26:31 +0000
Message-ID: <135881.rc748376239@nixpkgs.nixlore.dev>
In-Reply-To: <135881.rc744597267@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.rc744597267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r748376239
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

How about something like `eval "$var=$(printf %q "$arg")"`

It could also append to the previous value, so it can be used multiple times on the command line. I guess that'd be `append_*` although I think the argument parsing should be turned into a simple loop that consumes one or more arguments per iteration. Much simpler than this weird state machine business.
