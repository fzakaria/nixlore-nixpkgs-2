From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 1.4.1 -> 1.5.3
Date: Wed, 24 Mar 2021 07:55:01 +0000
Message-ID: <117445.r619412484@nixpkgs.nixlore.dev>
In-Reply-To: <117445@nixpkgs.nixlore.dev>
References: <117445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117445#pullrequestreview-619412484
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postPatch` should be removed. Upstream says [`install_requires=['elementpath>=2.1.2, <3.0.0'],`](https://github.com/sissaschool/xmlschema/blob/master/setup.py#L30). We have 2.2.0.

`pytestCheckHook`, `disabledTests` and `disabledTestPaths` could be used to modernize the testing part.

Update itself looks good to me.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117445#issuecomment-805578258)
- [x] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-117445/results/python38Packages.xmlschema/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import xmlschema
>>> schema = xmlschema.XMLSchema("/home/nix-pkgs/nixpkgs/shiporder.xsd")     
>>> schema.is_valid("/home/nix-pkgs/nixpkgs/shiporder.xml")
True
```
