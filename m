From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make slstatus able to patch from diff
Date: Wed, 30 Sep 2020 10:27:03 +0000
Message-ID: <96675.c701304365@nixpkgs.nixlore.dev>
In-Reply-To: <96675@nixpkgs.nixlore.dev>
References: <96675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96675#issuecomment-701304365
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please excuse the delay on my side. This PR slipped under my radar.

> postpatch just patch the "inherit" patch given so the order here matter.

I'm not sure if I understood you correctly, but botch `patches` and `postPatch` are [part of the `patch` phase](https://nixos.org/manual/nixpkgs/unstable/#ssec-patch-phase). These two are processed almost independently of each other. Thus, at first all `patches` will be applied. Afterwards the `postPatch` hook will be executed. Their only connection is the order: `patches` first, `postPatch` second.

However, the current state is to use `preBuild` instead of `postPatch` to create the configuration file. Between the `patch` and `build` phase is the `configuration` phase, as the [documentation](https://nixos.org/manual/nixpkgs/unstable/#ssec-controlling-phases) says. This phase handles the execution of [`./configure` or the like](https://nixos.org/manual/nixpkgs/unstable/#ssec-configure-phase).

Nevertheless this `configuration` phase does nothing for `slstatus`. There is no `configure` file in [the source](https://git.suckless.org/slstatus/files.html) and afaik suckless' philosophy considers this as bloat. If you look at a [recent build](https://hydra.nixos.org/build/126624932/nixlog/1), there is "no configure script, doing nothing" for the `configure` phase. This leaves us with `patches` (`patch` phase), nothing to do (`configure` phase), `preBuild` (`build` phase).

Thus, the execution order is the same: `patches` first, `postPatch`/`preBuild` second; and nothing in between. I do not see the change your Pull Request tries to introduce. Perhaps I am missing something, sorry. Could you please show a real example (one or two patches) which does not work currently, but will work after your changes are introduced.
