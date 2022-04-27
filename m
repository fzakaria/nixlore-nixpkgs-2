From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 21:16:23 +0000
Message-ID: <170346.c1111491635@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#issuecomment-1111491635
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if we are going to support all the common cases for this feature, we need to support:

1. `requirements.txt` :heavy_check_mark: 
2. `setup.cfg`
3. `setup.py`

This would cover most usage here in nixpkgs because this issue comes mostly from `setuptools` based tooling. Flit or Poetry have a much more smart dependency resolution system, so you wouldn't want to arbitrary change the versions.

The second one seems easy: `setup.cfg` uses a INI file based format from the looks of it, so I think we can parse it using `configparser` (already included in Python).

The third one is the hardest (and sadly it is also sees to be the most used in nixpkgs): it is an arbitrary Python script. We can use the approach of regex to make it work, however in this case it will be impossible to implement a automatic patching like we have with `requirements.txt`. We could simply raise an exception if `relaxPythonDeps = true;` is passed if the file is a `setup.py` one, though, and them implementing via regex is ok-ish (not ideal).

To correctly implement it we probably need an actual Python parser, or maybe some hacks in the Python script. It will not be easy though. I am also accepting other suggestions.
