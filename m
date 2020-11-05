From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-python-libraries: write in commit messages it was generated automatically
Date: Thu, 05 Nov 2020 17:04:44 +0000
Message-ID: <102933.c722509014@nixpkgs.nixlore.dev>
In-Reply-To: <102933@nixpkgs.nixlore.dev>
References: <102933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102933#issuecomment-722509014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

implementing this is pretty easy. But what would you want to see?

a normal commit:
```
python3Packages.numpy: 1.16 -> 1.19
```
ofborg builds attr paths before the `:`, so I think we should add a suffix
```
python3Packages.numpy: 1.16 -> 1.19 (auto-generated)
```
for the body:
```
This commit was automatically generated through the `update-python-libraries.py` script

To attempt updating all python packages, run:
GITHUB_API_TOKEN=<token> maintainers/scripts/update-python-libraries \
  --commit \
  --use-pkgs-prefix \
  pkgs/development/python-modules/*/default.nix
```
maybe a footer for more info:
```
Please refer to pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
for more information in regards to using the script.
```
