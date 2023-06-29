From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless-ngx: classifier training hangs & times out
Date: Thu, 29 Jun 2023 19:41:20 +0000
Message-ID: <240591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240591
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Directly related to this discussion: https://github.com/paperless-ngx/paperless-ngx/discussions/2373

paperless-ngx runs a hourly `documents.tasks.train_classifier` celery beat task.  This is supposed to take a few minutes on most systems, but on NixOS (for some users, at least) the task runs forever and is eventually killed by the celery timeout.  The affected worker process doesn't respond to SIGTERM or even SIGQUIT; only SIGKILL can interrupt it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up paperless-ngx and add some documents to it
2. Wait a while(?) or manually trigger the train_classifier task
3. It times out after 30 minutes, probably.

### Expected behavior
The classifier training task should finish successfully in a few minutes or less.

### Screenshots

### Additional context
See https://github.com/paperless-ngx/paperless-ngx/discussions/2373 for more background.  This appears to be specific to paperless-ngx on NixOS.

### Notify maintainers

@lukegb @gador @erikarvstedt @Flakebi 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 23.05 (Stoat), 23.05.git.9790f3242da2M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(benley): `""`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240591
