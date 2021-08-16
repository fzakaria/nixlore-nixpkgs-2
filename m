From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-resumable-media: 1.3.1 -> 1.3.3
Date: Mon, 16 Aug 2021 02:40:39 +0000
Message-ID: <134176.c899173965@nixpkgs.nixlore.dev>
In-Reply-To: <134176@nixpkgs.nixlore.dev>
References: <134176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134176#issuecomment-899173965
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134176` at b8bc5f20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  2 packages failed to build:

- python38Packages.pathy <https://gist.github.com/00e16734b920ba0dc620141e74b68768>
- python39Packages.pathy <https://gist.github.com/06809541ad01ae7e3dd5c83d517433ab>

  14 packages built successfully:

- dvc-with-remotes
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-storage
- python38Packages.google-resumable-media
- python38Packages.smart-open
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.google-resumable-media
- python39Packages.smart-open
- snakemake

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-google-auth-1.31.0

Near pkgs/development/python-modules/google-resumable-media/default.nix:24:3:
```
   |
24 |   checkInputs = [ google-auth google-cloud-testutils mock pytestCheckHook pytest-asyncio ];
   |   ^
```
Near pkgs/development/python-modules/google-resumable-media/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ google-auth google-crc32c requests ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-google-auth-1.31.0

Near pkgs/development/python-modules/google-resumable-media/default.nix:24:3:
```
   |
24 |   checkInputs = [ google-auth google-cloud-testutils mock pytestCheckHook pytest-asyncio ];
   |   ^
```
Near pkgs/development/python-modules/google-resumable-media/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ google-auth google-crc32c requests ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
