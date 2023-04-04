From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Tue, 04 Apr 2023 12:18:12 +0000
Message-ID: <224457.c1495873688@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1495873688
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tensorflow, which is a dependency for so many things, is being marked [insecure](https://github.com/NixOS/nixpkgs/pull/224436) and needs to be updated lest hydra stop building it. This is a blocker because users can't afford to just build tensorflow locally.

Unfortunately, tensorflow is too big and complex to be handled by the automatic python updates offered by the Python maintainers (such automatic updates tend to result in a cascade of breakages), and it's not quite in scope of CUDA maintainers either.

In other words, it would seem that we lack a team that could take responsibility of the machine learning and scientific computing infrastructure, and own tensorflow (opencv4, pytorch, jax, ...) in particular

- [ ] https://github.com/NixOS/nixpkgs/issues/224353
  - [x] EDIT of 2023-04-21: https://github.com/NixOS/nixpkgs/pull/224846 Has been merged and backported, addressing the CVEs. Many thanks to @risicle!

Kudos to @mweinelt for bringing this up on matrix

EDIT of 2023-04-21: Tensorflow is being built and cached by hydra, altough I'm still some new errors on [Darwin](https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.tensorflow.x86_64-darwin)
