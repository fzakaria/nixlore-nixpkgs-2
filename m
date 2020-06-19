From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Fri, 19 Jun 2020 08:47:55 +0000
Message-ID: <89731.c646518508@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-646518508
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I suspect that several java depended packages will break.

The current plan is to do something similar to what was done at https://github.com/NixOS/nixpkgs/pull/89264 : 
1. Make 14 the default at `all-packages,nix`
2. Iterate (I did it with `git grep` but it's possible there's a smarter way) all usages of `jdk` without an explicit version suffix and replace these usages with `jdk8` specifically.

The goal of part (2) is to make ofborg label the PR as `1:rebuild-linux` where the only changed path is the rename `jdk 8 ->14`.

With ffmeg it was a `135 files changed, 279 insertions(+), 279 deletions(-)` PR, but with jdk, I expect it to touch something like ~500 files ... If you are up to contribute, I'd love to get help with this tedious task.

> Maybe it would make sense to introduce some kind of lts (java 11) and legacy (java 8) aliases.

The point is that whatever is called `jdk` should point to the latest version, with or without aliases. The fact that a certain jdk update isn't backwards compatible doesn't mean we should be stuck with it as Nixpkgs' default for ever. See https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026
