From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Mon, 01 Mar 2021 08:08:40 +0000
Message-ID: <114670.r600469438@nixpkgs.nixlore.dev>
In-Reply-To: <114670@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#pullrequestreview-600469438
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work. We are down to three remaining issues. Two are not blockers.

`nixpkgs-hammering` complain about the ordering. A lot of people place `propagatedBuildInputs` before `checkInputs` as it makes manual checking easier (`propagatedBuildInputs` don't have to be repeated in `checkInputs`). `buildInputs` and `nativeBuildInputs` comes first.

```bash
When evaluating attribute ‘pleroma-bot’:
warning: attribute-ordering
The lists of dependencies, including the attribute “buildInputs” should preferably come before lists of dependencies’ “checkInputs” attribute in the expression.

Near /home/fab/nixpkgs/pkgs/development/python-modules/pleroma-bot/default.nix:23:3:
   |
23 |   checkInputs = [ pytestCheckHook ];
   |   ^
Near /home/fab/nixpkgs/pkgs/development/python-modules/pleroma-bot/default.nix:25:3:
   |
25 |   buildInputs = [ requests-mock ];
   |   ^
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
```

Please run `nixpkgs-fmt`. `src` seems a little off.
