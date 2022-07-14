From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mlflow ui` raises ModuleNotFoundError
Date: Thu, 14 Jul 2022 10:13:06 +0000
Message-ID: <161049.c1184259509@nixpkgs.nixlore.dev>
In-Reply-To: <161049@nixpkgs.nixlore.dev>
References: <161049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161049#issuecomment-1184259509
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same applies to `mlflow server`, but not when run inside `nix-shell -p python3.pkgs.mlflow`. This turns out to be because the `nix-shell` invocation puts `mlflow` in its `PYTHONPATH`. The `mlflow` command is wrapped such that it sets the site packages correctly from within python. However, the next thing it does is run an os command in order to execute `gunicorn`, which will try to load `mlflow` again and fail. The correct context is only available within the initial python process due to its wrapper and is not exposed to the shell commands it executes.

Someone seems to have tried to fix this by creating `mlflow-server` in `pkgs/servers/mlflow-server/default.nix` but this gives me the same error. Besides, it would really be much neater if `mlflow server` and `mlflow ui` would just work.
