From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 22 Mar 2021 02:58:33 +0000
Message-ID: <112477.r617099285@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#pullrequestreview-617099285
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've added some nitpicks (e.g. minor, possibly subjective, formatting) and some crucial changes (e.g. `fetchGit` -> `fetchgit`, `releaseMix` -> `mixRelease`, ...).

I was _not_ able to build a Mix project with private Git dependencies:

```
@nix { "action": "setPhase", "phase": "installPhase" }
installing
warning: the VM is running with native name encoding of latin1 which may cause Elixir to malfunction as it expects utf8>
* Getting ELIDED (ssh://****:****@ELIDED - 0.1.1)
No user exists for uid 1000
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

My user id is 1001 fwiw.

I tried various methods of marshaling the private URLs, without success. Locally and in CI, for example, I use `git config ...insteadOf ...`.

I was, however, able to follow the documentation and build a Mix project that has only public Hex dependencies. I don't think my particular case should necessarily be a blocker.
