From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Fri, 13 Oct 2023 16:03:32 +0000
Message-ID: <256516.c1761755126@nixpkgs.nixlore.dev>
In-Reply-To: <256516@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#issuecomment-1761755126
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird. I'm guessing the failure now is because for some reason `poetry2nix` doesn't work within the `pkgs/by-name` check. The attribute builds just fine for me.

apologies for suggesting the pkgs/by-name.

i pulled your branch and looking at the workflow i can reproduce the error using:
```sh
nix-build -A tests.nixpkgs-check-by-name
result/bin/nixpkgs-check-by-name .
```

which seems to execute something like:
```
nixpkgs=/path/to/repo
echo '["harlequin"]' > attrsPath
nix-instantiate --eval --json --strict --readonly-mode --restrict-eval --show-trace --arg attrsPath ./attrsPath -I ./attrsPath --arg nixpkgsPath $nixpkgs -I $nixpkgs $nixpkgs/pkgs/test/nixpkgs-check-by-name/src/eval.nix
```

and dies for me when it can not find the harlequin drv. but if i run nix-build -A harlequin then run the check everything passes fine.

created Issue #261052
