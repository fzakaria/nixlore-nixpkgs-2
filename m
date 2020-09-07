From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.telethon: Patch find_library call for libssl
Date: Mon, 07 Sep 2020 17:28:56 +0000
Message-ID: <97349.r483674249@nixpkgs.nixlore.dev>
In-Reply-To: <97349@nixpkgs.nixlore.dev>
References: <97349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97349#pullrequestreview-483674249
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please add `openssl` to the inputs. And think in `python-packages.nix` please do:
```
  telethon = callPackages ..... {
     inherit (pkgs) openssl;
  };
```
to avoid importing the "openssl" python package

```
while evaluating 'callPackageWith' at /home/jon/.cache/nixpkgs-review/pr-97349/nixpkgs/lib/customisation.nix:117:35, called from /home/jon/.cache/nixpkgs-review/pr-97349/nixpkgs/pkgs/top-level/python-packages.nix:6800:14:
while evaluating 'makeOverridable' at /home/jon/.cache/nixpkgs-review/pr-97349/nixpkgs/lib/customisation.nix:67:24, called from /home/jon/.cache/nixpkgs-review/pr-97349/nixpkgs/lib/customisation.nix:121:8:
undefined variable 'openssl' at /home/jon/.cache/nixpkgs-review/pr-97349/nixpkgs/pkgs/development/python-modules/telethon/default.nix:15:45
```
