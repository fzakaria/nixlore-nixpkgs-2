From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-utils: fix dependency graph
Date: Sat, 02 Oct 2021 20:02:03 +0000
Message-ID: <140118.c932813123@nixpkgs.nixlore.dev>
In-Reply-To: <140118@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118#issuecomment-932813123
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current master @ 810ed7a053191b5f8c9700dcf8b21eef5a28e887 is broken:
```
$ nix-build . -A neovim.tests.run_nvim_with_plug
this derivation will be built:
  /nix/store/2sqmbn45hiwjqinsdk6gvqi6g3jsyr14-test-neovim-0.5.1-with-plug.drv
building '/nix/store/2sqmbn45hiwjqinsdk6gvqi6g3jsyr14-test-neovim-0.5.1-with-plug.drv'...
=11;?(B112112Error detected while processing /nix/store/chxzgcnfb704x4jpafjrnazn7qsg9kpa-ini                                                 

t.vim:
line   10:
E185: Cannot find color scheme 'base16-tomorrow-night'112



Error detected while processing command line:

112(B>
/nix/store/k1ci4rxb8rqqavf88r2al59vgbhnrv33-test-neovim-0.5.1-with-plug

$ git status
On branch master
Your branch is up to date with 'origin/master'.

nothing to commit, working tree clean
```

and it looks like the tests didn't check anything:
```
$ nix-build . -A neovim.tests.run_nvim_with_plug
this derivation will be built:
  /nix/store/2sqmbn45hiwjqinsdk6gvqi6g3jsyr14-test-neovim-0.5.1-with-plug.drv
building '/nix/store/2sqmbn45hiwjqinsdk6gvqi6g3jsyr14-test-neovim-0.5.1-with-plug.drv'...
=11;?(B112112Error detected while processing /nix/store/chxzgcnfb704x4jpafjrnazn7qsg9kpa-ini                                                 

t.vim:
line   10:
E185: Cannot find color scheme 'base16-tomorrow-night'112



Error detected while processing command line:

112(B>
/nix/store/k1ci4rxb8rqqavf88r2al59vgbhnrv33-test-neovim-0.5.1-with-plug

$ echo $?
0
```

I've pushed a new version which fixes the test.

I have a limited knowledge of vim scripts, not sure I can fix vim-plug itself.
