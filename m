From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Fri, 19 Mar 2021 18:52:48 +0000
Message-ID: <116367.c803042495@nixpkgs.nixlore.dev>
In-Reply-To: <116367@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#issuecomment-803042495
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> +          aliases = lib.optionalAttrs (config.allowAliases or true) (import ../../../top-level/python-aliases.nix lib);
> ```

This won't work, since `aliases == {}` if `config.AllowAliases == false` when it should be a function in that case.
