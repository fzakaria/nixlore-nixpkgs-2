From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Wed, 03 Aug 2022 21:27:44 +0000
Message-ID: <185049.c1204501990@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1204501990
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooh, I love this idea :heart:! To avoid duplication, would it make sense to base [nixpkgs-mark-broken](https://github.com/Mindavi/nixpkgs-mark-broken ) off of the json output of [hydra-check](https://github.com/nix-community/hydra-check)?

Also, what should we do in the rare cases where the package can build locally, but fails to build in hydra for whatever reason. For example, `python3Packages.pygls` builds fine locally on Darwin, but fails in hydra: https://hydra.nixos.org/build/186162604/nixlog/1. I'm not quite sure how to fix this :confused:.

### Responses to Open questions

> What if a build is broken on the 4 platforms hydra typically builds (x86_64-{linux,darwin}, aarch64-{linux,darwin}? Should it mark meta.broken = true; to mark broken for all platforms? I think it makes sense since we otherwise cannot track it it's healthy anyway.

  I think this is reasonable, this is better than the situation where you manually mark it as `broken = true` when you only tested one platform. If some obscure package only builds on an architecture we don't run hydra on, it should only list that platform as a supported platform.

> What if someone is just fixing the build and then a mark-broken PR is merged? -> I'd say that that's an acceptable risk and that it's easy to unmark a package broken again, especially with a good commit message giving some background about when and how.

I think that should be ok, this could happen anyway with manually marking a package as broken, right? Maybe it could be useful to have a bot that checks when a PR touches a package that has been marked as broken after the merge base?
