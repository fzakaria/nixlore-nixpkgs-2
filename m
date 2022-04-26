From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Tue, 26 Apr 2022 13:05:36 +0000
Message-ID: <135881.rc858689748@nixpkgs.nixlore.dev>
In-Reply-To: <135881.rc744597267@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.rc744597267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r858689748
X-GitHub-Login: milahu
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

`declare "$var=$arg"` ...
