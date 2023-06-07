From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: use absolute path for binary in hook
Date: Wed, 07 Jun 2023 14:15:18 +0000
Message-ID: <194950.c1580912060@nixpkgs.nixlore.dev>
In-Reply-To: <194950@nixpkgs.nixlore.dev>
References: <194950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194950#issuecomment-1580912060
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@9999years  I just ran into a problem with this and I'm curious if you have encountered it and how you would handle this in a project:

1. I have my development environment in a flake
2. I install the pre-commit hooks
3. I bump `nixpkgs` of that flake
4. I run system garbage collection
5. I run into an issue with: `/home/knedlsepp/repo/.git/hooks/pre-commit: line 13: /nix/store/5rjd9j897459220y4cvapbj88yxz2h4l-python3.10-pre-commit-2.20.0/bin/pre-commit: No such file or directory` because the `pre-commit` I originally used is no longer to be found on the system.

It seems the previous solution of erroring `echo '`pre-commit` not found. Did you forget to activate your virtualenv?'` would be preferable in that case.
