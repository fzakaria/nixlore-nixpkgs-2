From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 21 Nov 2021 23:35:50 +0000
Message-ID: <146765.c974920470@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-974920470
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Marco-Sulla i'm increasingly thinking this might be _our_ bug, possibly related to the funny stuff we have to do to make the macos sdk "reproducible" (as much as is possible).

I’m not sure it’s just a Nix problem. I can also reproduce it using Python 3 from Xcode and `frozendict` installed via `pip`.
```
$ which python3
/usr/bin/python3
$ python3 -m venv venv
$ source venv/bin/activate.fish
(venv) reckenrode@dyrstelice ~ [0|1]> pip install --no-binary=frozendict frozendict
Collecting frozendict
  Downloading frozendict-2.1.0.tar.gz (1.1 MB)
     |████████████████████████████████| 1.1 MB 2.7 MB/s 
Skipping wheel build for frozendict, due to binaries being disabled for it.
Installing collected packages: frozendict
    Running setup.py install for frozendict ... done
Successfully installed frozendict-2.1.0
WARNING: You are using pip version 20.2.3; however, version 21.3.1 is available.
You should consider upgrading via the '/Users/reckenrode/venv/bin/python3 -m pip install --upgrade pip' command.
(venv) reckenrode@dyrstelice ~> python3
Python 3.8.9 (default, Aug  3 2021, 19:21:54) 
[Clang 13.0.0 (clang-1300.0.29.3)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import frozendict
>>> import pickle
>>> pickle.dumps(frozendict.frozendict({1: 2}))
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
_pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
>>> 
```
