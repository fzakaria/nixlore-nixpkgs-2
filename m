From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dashy
Date: Mon, 02 Dec 2024 00:11:11 +0000
Message-ID: <246137.c2510321682@nixpkgs.nixlore.dev>
In-Reply-To: <246137@nixpkgs.nixlore.dev>
References: <246137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246137#issuecomment-2510321682
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone,
Turns out I missed this package request when I made the initial PRs, so nobody got a mention - sorry everyone and thanks @flyfloh for catching that!

I thought I should make note that the package is currently broken - TL;DR is no settings ever actually get applied. I'm making a PR to fix this, which I'll link to this PR.

> It's a bit annoying because it likes to run `yarn build` at runtime when you change the config, even though I'm not sure it needs to. It also depends on nodejs 16, which is EOL

@yorickvP - This is actually what the docker image upstream does - it runs a node server that serves the static webapp, which gets rebuilt whenever you make changes. In the current package I've diverged from that, instead opting to build the static webapp once at build, and serve it with nginx rather than running a full node server - there's more information in the initial PR (with some links to the relevant docs upstream) if you want to take a closer look.
The primary benefit of this approach is that it's much more lightweight, since a full node server typically takes upwards of 1.3GB (based on when I was running dashy in docker), compared to the ~10 MB it takes to run nginx. In the future I'd like to support running a node server for those that want it (some features such as widgets are unavailable without it), so I'll likely reference your module for that. Is [this](https://git.yori.cc/yorick/dotfiles/src/commit/4adbb2de9ee4d515481f998bd10344258f22c774/nixos/modules/dashy.nix) the most recent version of the module, or were there later revisions?

Lastly regarding node 16, I'm sticking with `nodePackages.nodejs`, which currently points to 20.18.0. I'm not sure if that will change when it comes to running the full server or not.
