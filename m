From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: use absolute path for binary in hook
Date: Wed, 07 Jun 2023 15:57:07 +0000
Message-ID: <194950.c1581112883@nixpkgs.nixlore.dev>
In-Reply-To: <194950@nixpkgs.nixlore.dev>
References: <194950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194950#issuecomment-1581112883
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp The workflow I prefer is to have a shell hook that runs `pre-commit install` when `nix develop` or `nix-shell` is entered. If you garbage collect your system, you will then need to re-enter the development shell to recreate the Git hooks. I find this to be low friction but your mileage may vary.

It might be a good idea to add a check and a better error message, though:

```bash
if [[ -x /nix/store/5rjd9j897459220y4cvapbj88yxz2h4l-python3.10-pre-commit-2.20.0/bin/pre-commit ]]; then
  /nix/store/5rjd9j897459220y4cvapbj88yxz2h4l-python3.10-pre-commit-2.20.0/bin/pre-commit $@
else
  echo "pre-commit not found..."
  # Or possibly
  pre-commit $@  # This will fail if pre-commit isn't on the $PATH
fi
```
