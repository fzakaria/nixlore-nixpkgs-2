From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Sun, 07 Jul 2024 16:55:42 +0000
Message-ID: <251418.c2212507921@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-2212507921
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik, I wonder if something has changed, because like @fidgetingbits, I also find that `nixpkgs-review pr 251418` succeeds.

I spent a bit of time with `asteroid-filterbanks` and had a hard time getting the pre-commit hooks to succeed with or without this change (see :point_up: for details about the failure).

I also tested this change with `pyannote-audio`.  It fails with the same error in all three cases:
- pre-commit installed via pip
- pre-commit installed via nix (without this change)
- pre-commit installed via nix (with this change)

```
pyannote/audio/core/io.py:37:1: F401 'numpy as np' imported but unused
```

I'm not sure if these are cases where pre-commit is failing to be as deterministic as it aims to, or whether they're cases where maintainers have pushed commits without first running their pre-commit hooks, but as far as I can see, there's no indication that this change makes things any worse in those repos.
