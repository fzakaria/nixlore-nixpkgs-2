From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and Discord doesn't use xdg-open correctly when using sway
Date: Wed, 02 Sep 2020 10:29:40 +0000
Message-ID: <96897.c685579153@nixpkgs.nixlore.dev>
In-Reply-To: <96897@nixpkgs.nixlore.dev>
References: <96897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96897#issuecomment-685579153
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently rebuilding Chromium with nix-env -f . -iA chromium, how do I avoid the full rebuild?

Next time you can try to e.g. cherry-pick the commit onto a channel like nixos-unstable. Should've mentioned that, sorry. In that case my branch was based on master the `master` branch and the `chromium-unwrapped` build on Hydra was still pending.

> Just finished compiling, idd it works. On the other hand is it really a good solution?

I don't really see a problem with it. It is a bit strange/hacky but Chromium depends on these binaries and in such cases we usually prefix `$PATH` accordingly (see `git grep -- "--prefix PATH"` for other Nixpkgs examples, usually via `wrapProgram`).
