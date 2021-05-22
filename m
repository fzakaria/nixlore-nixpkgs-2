From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Sat, 22 May 2021 22:02:05 +0000
Message-ID: <116367.r666213592@nixpkgs.nixlore.dev>
In-Reply-To: <116367@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#pullrequestreview-666213592
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

seems to work as expected:
```
[nix-shell:~/.cache/nixpkgs-review/pr-116367]$ nix-build ./nixpkgs/ -A python3Packages.smart_open
/nix/store/yrnw7sl5iaqb1xvyjbj0fmjny6lph37l-python3.8-smart-open-4.2.0

[nix-shell:~/.cache/nixpkgs-review/pr-116367]$ nix-build ./nixpkgs/ -A python3Packages.smart-open
/nix/store/yrnw7sl5iaqb1xvyjbj0fmjny6lph37l-python3.8-smart-open-4.2.0

[nix-shell:~/.cache/nixpkgs-review/pr-116367]$ nix-build -E 'with import ./nixpkgs { config.allowAliases = false; };  python3Packages.smart_open'
error: attribute 'smart_open' missing

       at «string»:1:58:

            1| with import ./nixpkgs { config.allowAliases = false; };  python3Packages.smart_open
             | 

[nix-shell:~/.cache/nixpkgs-review/pr-116367]$ nix-build -E 'with import ./nixpkgs { config.allowAliases = true; };  python3Packages.smart_open'
/nix/store/yrnw7sl5iaqb1xvyjbj0fmjny6lph37l-python3.8-smart-open-4.2.0
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
