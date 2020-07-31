From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frama-c: No Why3 provers detected
Date: Fri, 31 Jul 2020 15:03:03 +0000
Message-ID: <94344.c667166859@nixpkgs.nixlore.dev>
In-Reply-To: <94344@nixpkgs.nixlore.dev>
References: <94344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94344#issuecomment-667166859
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I was 20 minutes too eager to create this issue. Some more googling lead me to the following [thread](http://linux-unix-open-source.1053819.n5.nabble.com/frama-c-can-t-start-up-on-simple-example-td5982281.html), which links to [this](https://git.frama-c.com/pub/frama-c/-/issues/12) gitlab issue, stating that instead of `why3 config --detect` one should use `why3 config --full-config`. Apparently this changed in why3 1.3, but it has not yet propagated to the frama-c website docs. I've tested this and it indeed works for the `-wp` command mentioned in the issue.

I think it would be nice if the nix version of frama-c + provers would not require you to run this initial "why3 bootstrapping" command, but unfortunately I have no idea how to approach this. If other people have tips/ideas/leads for me however I'd be interested.

Re: the issue, if it is normal that this magic why3 command needs to be run first, it can be closed as far as I'm concerned. But if we want to get rid of that step maybe we should keep it open.
