From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wandb: disable more tests
Date: Sat, 29 Apr 2023 16:18:26 +0000
Message-ID: <228803.c1528822612@nixpkgs.nixlore.dev>
In-Reply-To: <228803@nixpkgs.nixlore.dev>
References: <228803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228803#issuecomment-1528822612
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it's building fine for me on aarch64-darwin:
```
nixpkgs on  master on ☁️  (us-west-2)
❯ git log -1 --format="%H"
9a382aa6ca1ebd1342e0a2f233a6fdd1a35d57fa

nixpkgs on  master on ☁️  (us-west-2)
❯ nix-build -A python3Packages.wandb
/nix/store/4bk0gff715jf9jlf9wknaxbhqni94svp-python3.10-wandb-0.15.0
```

However, I can see from https://hydra.nixos.org/build/217805920/nixlog/1 that the `test_artifacts_cache_cleanup` test in `tests/pytest_tests/unit_tests/test_artifacts/test_storage.py` is failing on x86_64-linux.

Is there a log for the aarch64-darwin failures you've seen? The link only says that the build timed out.

Whatever the case may be we should raise these issues upstream and add comments pointing to those issues. If the issues are platform-specific we should add them conditionally.
