From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange: init at 0.4.0
Date: Wed, 12 Jul 2023 09:47:12 +0000
Message-ID: <242630.c1632194465@nixpkgs.nixlore.dev>
In-Reply-To: <242630@nixpkgs.nixlore.dev>
References: <242630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242630#issuecomment-1632194465
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your `src` fails, not `melange` itself.

Which you probably can't reproduce locally on your machine, since that's a fixed-output-derivation, already in your `/nix/store`.
You can force a rebuild of it by setting the `src.hash` to `lib.fakeHash` (or `""`), or by running `nix-build -A melange.src --check`.

Build error logs (`-A melange` should yield the same):
```
❯ nix-build -A melange.src
this derivation will be built:
  /nix/store/k6i2nhcqxp0j6hd99vvd2jkd364b8dq8-source.drv
building '/nix/store/k6i2nhcqxp0j6hd99vvd2jkd364b8dq8-source.drv'...
exporting https://github.com/chainguard-dev/melange.git (rev v0.4.0) into /nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source
Initialized empty Git repository in /nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source/.git/
remote: Enumerating objects: 245, done.
remote: Counting objects: 100% (245/245), done.
remote: Compressing objects: 100% (214/214), done.
remote: Total 245 (delta 28), reused 135 (delta 15), pack-reused 0
Receiving objects: 100% (245/245), 712.40 KiB | 2.34 MiB/s, done.
Resolving deltas: 100% (28/28), done.
From https://github.com/chainguard-dev/melange
 * tag               v0.4.0     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Enumerating objects: 244, done.
Counting objects: 100% (244/244), done.
Compressing objects: 100% (228/228), done.
Writing objects: 100% (244/244), done.
Total 244 (delta 26), reused 215 (delta 0), pack-reused 0
Enumerating objects: 244, done.
Nothing new to pack.
/nix/store/32ihbg0l1v9v4bs9x0shmp4kdjsym3qq-stdenv-linux/setup: line 132: shell: command not found
/nix/store/32ihbg0l1v9v4bs9x0shmp4kdjsym3qq-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
```

The issue is the `shell` in `SOURCE_DATE_EPOCH=$(shell git log -1 --pretty=%ct)` you copied from the upstream Makefile

https://github.com/chainguard-dev/melange/blob/0488212980b85f22ce901a960b6febdd1733a31e/Makefile#L24-L30

Dropping `shell` from that lines seems to fix it.

But you don't necessarily need to resolve/lookup the underlying `version.gitCommit` and `version.buildDate` values.
It's very common to just set whatever build date variable a program might take as input as `1970-01-01` and `gitCommit` set to `src.rev`.

Up to you, if you want to keep your `src.postFetch` phase, for slightly more correct values.
But if so, it needs some more polishing :)
