From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit clobbers python311 PYTHONPATH entries with references to python310 packages
Date: Sat, 29 Apr 2023 19:04:46 +0000
Message-ID: <223275.c1528851835@nixpkgs.nixlore.dev>
In-Reply-To: <223275@nixpkgs.nixlore.dev>
References: <223275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223275#issuecomment-1528851835
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case it's sort of the opposite. I had a Python env (`python310.withPackages`) using Python 3.10 with `pre-commit` together in a `mkShell` and that worked fine. I bumped the env to Python 3.11 recently and that made `pre-commit` stop working: `/nix/store/412d25bdawy2idxfpnis8vjcm8cz2ag7-python3-3.10.11/bin/python3.10: Error while finding module specification for 'pre_commit.meta_hooks.check_hooks_apply' (ModuleNotFoundError: No module named 'pre_commit')`.

When I printed the `PYTHONPATH` just before [this line](https://github.com/pre-commit/pre-commit/blob/148df0d718c210e55749d746d277d08056a44921/pre_commit/clientlib.py#L212) was run I noticed everything references Python 3.11, even though `pre-commit` was running via Python 3.10. That gave me the hint to roll back the env to 3.10, which fixes `pre-commit`.
