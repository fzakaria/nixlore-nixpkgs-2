From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sat, 15 Aug 2020 21:35:40 +0000
Message-ID: <94537.r468018581@nixpkgs.nixlore.dev>
In-Reply-To: <94537@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#pullrequestreview-468018581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is just meant to be just the application, and you don't need to export the package as a python package, then it should probably be moved out of `python-modules` and packaged as an application. Please see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications and https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function

then you would just do something like:
```
mkDerivationWith buildPythonApplication rec {
 ... 
}
```
