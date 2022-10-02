From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mypy: 0.971 -> 0.981
Date: Sun, 02 Oct 2022 11:08:34 +0000
Message-ID: <194051.c1264615383@nixpkgs.nixlore.dev>
In-Reply-To: <194051@nixpkgs.nixlore.dev>
References: <194051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194051#issuecomment-1264615383
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My machine cannot run the `nixpkgs-review` since this change updated 207 packages and my hard drive is too small for the 20 GB additional download.

```
$ nixpkgs-review pr --post-result https://github.com/NixOS/nixpkgs/pull/194051
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/194051/head:refs/nixpkgs-review/1
remote: Enumerating objects: 11, done.
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 11 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (11/11), 3.33 KiB | 683.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   c1487a18d133..e1b6705b9a4b  master                -> refs/nixpkgs-review/0
   88bfad0416ce..8379e84818d9  refs/pull/194051/head -> refs/nixpkgs-review/1
warning: fetch normally indicates which branches had a forced update,
but that check has been disabled; to re-enable, use '--show-forced-updates'
flag or run 'git config fetch.showForcedUpdates true'
$ git worktree add /home/me/.cache/nixpkgs-review/pr-194051/nixpkgs e1b6705b9a4b89e69512597d68c1590a69ba6136
Preparing worktree (detached HEAD e1b6705b9a4b)
Updating files: 100% (32073/32073), done.
HEAD is now at e1b6705b9a4b Merge pull request #193782 from kilianar/pop-icon-theme-3.3.0
$ nix-env --option system x86_64-linux -f /home/me/.cache/nixpkgs-review/pr-194051/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 8379e84818d9594b93b37168d07463775084d860
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/me/.cache/nixpkgs-review/pr-194051/nixpkgs -qaP --xml --out-path --show-trace --meta
207 packages updated:
adl anime-downloader apache-airflow autosuspend azure-cli barman buku chia cmake-format cmake-language-server coconut coconut coconut conan cryptop cura cve-bin-tool datadog-agent datadog-process-agent dvc homeassistant-test-bsblan homeassistant-test-plugwise homeassistant-test-sia isort json-schema-for-humans mnamer mypy (0.971 → 0.981) nix-pin ocaml4.14.0-flitter-unstable openai paperless-ngx parsedmarc pgadmin pokete portmod prospector pwndbg pylint python3.10-adlfs python3.10-aiokef python3.10-algebraic-data-types python3.10-angr python3.10-angrcli python3.10-angrop python3.10-apache-airflow python3.10-applicationinsights python3.10-avro-python3 python3.10-azure-identity python3.10-baselines python3.10-betterproto python3.10-bsblan python3.10-cairo-lang python3.10-cattrs python3.10-concurrent-log-handler python3.10-dataclasses-json python3.10-dbx python3.10-diff-cover python3.10-diofant python3.10-django-stubs python3.10-dragonfly python3.10-duckdb python3.10-duckdb-engine python3.10-fingerprints python3.10-flake8-import-order python3.10-globus-sdk python3.10-gradient python3.10-ibis-framework python3.10-ics python3.10-immutables python3.10-isort python3.10-json-schema-for-humans python3.10-jupytext python3.10-msal-extensions python310Packages.mypy (0.971 → 0.981) python3.10-mypy-boto3-builder python3.10-numpy-stl python3.10-openai python3.10-pandas-stubs python3.10-parsedmarc python3.10-pipdeptree python3.10-pixelmatch python3.10-plugwise python3.10-portalocker python3.10-progressbar2 python3.10-pylama python3.10-pylint python3.10-pylint-celery python3.10-pylint-django python3.10-pylint-flask python3.10-pylint-plugin-utils python3.10-pyls-flake8 python3.10-pyls-isort python3.10-pyls-mypy python3.10-pyls-spyder python3.10-pylsp-mypy python3.10-pynamodb python3.10-pynput python3.10-pysiaalarm python3.10-PySychonaut python3.10-pytest-isort python3.10-pytest-mypy python3.10-pytest-mypy-plugins python3.10-pytest-pylint python3.10-python-lsp-black python3.10-python-lsp-server python3.10-python-utils python3.10-requests-cache python3.10-scancode-toolkit python3.10-setuptools-lint python3.10-spyder python3.10-spyse-python python3.10-sqlglot python3.10-statmake python3.10-tatsu python3.10-tvdb_api python3.10-typed-settings python3.10-typical python3.10-zimports python3.9-adlfs python3.9-aiokef python3.9-algebraic-data-types python3.9-angr python3.9-angrcli python3.9-angrop python3.9-apache-airflow python3.9-applicationinsights python3.9-avro-python3 python3.9-azure-identity python3.9-baselines python3.9-betterproto python3.9-bsblan python3.9-cairo-lang python3.9-cattrs python3.9-concurrent-log-handler python3.9-dataclasses-json python3.9-diff-cover python3.9-diofant python3.9-django-stubs python3.9-dragonfly python3.9-duckdb python3.9-duckdb-engine python3.9-fingerprints python3.9-flake8-import-order python3.9-globus-sdk python3.9-gradient python3.9-ibis-framework python3.9-immutables python3.9-isort python3.9-json-schema-for-humans python3.9-jupytext python3.9-msal-extensions python39Packages.mypy (0.971 → 0.981) python3.9-numpy-stl python3.9-openai python3.9-pandas-stubs python3.9-parsedmarc python3.9-pipdeptree python3.9-pixelmatch python3.9-plugwise python3.9-portalocker python3.9-progressbar2 python3.9-pylama python3.9-pylint python3.9-pylint-celery python3.9-pylint-django python3.9-pylint-flask python3.9-pylint-plugin-utils python3.9-pyls-flake8 python3.9-pyls-isort python3.9-pyls-mypy python3.9-pyls-spyder python3.9-pylsp-mypy python3.9-pynamodb python3.9-pynput python3.9-pysiaalarm python3.9-PySychonaut python3.9-pytest-isort python3.9-pytest-mypy python3.9-pytest-mypy-plugins python3.9-pytest-pylint python3.9-python-lsp-black python3.9-python-lsp-server python3.9-python-utils python3.9-requests-cache python3.9-scancode-toolkit python3.9-setuptools-lint python3.9-spyder python3.9-sqlglot python3.9-statmake python3.9-tvdb_api python3.9-typed-settings python3.9-zimports qtile remarkable-mouse spyder sqlfluff streamdeck-ui sublime-music thonny todoman topydo truvari tvnamer ulauncher vimplugin-vim-isort vscode-extension-ms-python-python zfs-replicate

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/me/.cache/nixpkgs-review/pr-194051/build.nix
error: interrupted by the user
$ git worktree prune
```
