From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Sun, 07 Feb 2021 18:31:01 +0000
Message-ID: <112318.c774727975@nixpkgs.nixlore.dev>
In-Reply-To: <112318@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#issuecomment-774727975
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112318` at f5e15c9d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages built:

- buildbot <https://gist.github.com/761835f6d1c66ae9320c716d0b7321a3> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/2f8e6991e4a8972584c0c18f8d22653c> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/7f7fa4f396c1e2e813575a70b40dcd47> (python38Packages.buildbot-ui)
- gnome-keysign <https://gist.github.com/560a1d219eac4f0d1084eec7779b5ac2>
- grab-site <https://gist.github.com/ca3c57e11934c985ad74677cf265e473>
- magic-wormhole <https://gist.github.com/faa6b4128ac06d478b0ec66153a6c50a> (python38Packages.magic-wormhole)
- python37Packages.autobahn <https://gist.github.com/b3bbf4c7635ac33303d3c919b3066b17>
- python37Packages.buildbot <https://gist.github.com/cc3d99ea185546331ef079f8e87e1f22>
- python37Packages.buildbot-full <https://gist.github.com/33b232e4ded41404e9f225107aea0f22>
- python37Packages.buildbot-ui <https://gist.github.com/ed1605b8b1681f1c24ebdf4f2331dad4>
- python37Packages.channels <https://gist.github.com/1ee2fc40595476de128cf27892412658>
- python37Packages.channels-redis <https://gist.github.com/b7cb5bcd87202969ba0547c897e61861>
- python37Packages.daphne <https://gist.github.com/7c5fd444484b2379b00b0ea94675fea7>
- python37Packages.magic-wormhole <https://gist.github.com/a58bf9463aa0e1927431e784ef674040>
- python37Packages.magic-wormhole-mailbox-server <https://gist.github.com/320cf7b25051e4b6c4985bf391ba5b5f>
- python37Packages.python-binance <https://gist.github.com/7d9e660ddf84a65863fe2069f848695e>
- python38Packages.autobahn <https://gist.github.com/174a0c40647cf13824709de9c24c8cfc>
- python38Packages.channels <https://gist.github.com/9272678ef06d55c8702f41dd26dd8afa>
- python38Packages.channels-redis <https://gist.github.com/222df01b9c372bf170bc323b611d6a38>
- python38Packages.daphne <https://gist.github.com/3264c8f692a5e35ff952165227fc4b03>
- python38Packages.magic-wormhole-mailbox-server <https://gist.github.com/4268c0be2dde64fc1d6365b8d72d00be>
- python38Packages.python-binance <https://gist.github.com/5ff6b8fdd766fd1cb97c506c216bb955>
- python39Packages.autobahn <https://gist.github.com/c6bbc97b1c7b135d5f799600c8e2a4b5>
- python39Packages.channels <https://gist.github.com/167b8231d92b6a754066c59eeae757cc>
- python39Packages.channels-redis <https://gist.github.com/6f911ce39b825fce50c999bcceea8dd5>
- python39Packages.daphne <https://gist.github.com/a4cee71b4972aeb82473ab4995bbb60b>
- python39Packages.magic-wormhole <https://gist.github.com/4ca2a790db6c09bdc91dc45586cb9287>
- python39Packages.magic-wormhole-mailbox-server <https://gist.github.com/f0151b57d3d4ed2d84cd83664cc48db1>
- python39Packages.python-binance <https://gist.github.com/8e1459c709bb6f6d96411df9e8c999c2>

  3 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix:17:3:
```
   |
17 |   checkPhase = ''
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/default.nix:101:7:
```
    |
101 |       license = licenses.gpl2;
    |       ^
```
