From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Fri, 30 Oct 2020 16:14:19 +0000
Message-ID: <99004.c719647797@nixpkgs.nixlore.dev>
In-Reply-To: <99004@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#issuecomment-719647797
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commits are a significant rework based on @doronbehar's suggestion, at the expense of keeping the packages unsynchronized as they are today.

iosevka-bin can be updated with `genericUpdater`, but it needs a `src` attribute pointing to itself for that to work, because of

https://github.com/NixOS/nixpkgs/blob/242441fea2a8981dccf5800288c7ca02a1c31cac/pkgs/common-updater/scripts/update-source-version#L82-L83

iosevka's update script now only needs to change a URL in node-packages.json, but that update isn't propagated to the `iosevka` package until node-packages.nix is regenerated.

Since the two packages are again separated, this may be better off as two separate PRs. I'm marking this up as a draft so it doesn't get merged until at least I've cleaned up the commits.
