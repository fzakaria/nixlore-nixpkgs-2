From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Tue, 30 Nov 2021 03:18:19 +0000
Message-ID: <146765.c982245479@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-982245479
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you run `./test/debug.py 100`?

This is what I get with Python 3.8 from Nix:

```
frozendict_class(dict_1)
frozendict_class(dict_3)
frozendict_class()
frozendict_class({})
frozendict_class([])
frozendict_class({}, **{})
frozendict_class(**dict_1)
frozendict_class(dict_1, **dict_2)
frozendict_class(fd_1)
fd_1.copy()
fd_1 == dict_1
fd_1 == fd_1
pickle.loads(pickle.dumps(fd_1))
frozendict_class(dict_1_items)
fd_1.keys()
fd_1.values()
fd_1.items()
frozendict_class.fromkeys(dict_1)
frozendict_class.fromkeys(dict_1, 1)
frozendict_class.fromkeys(dict_1_keys)
frozendict_class.fromkeys(dict_1_keys, 1)
frozendict_class.fromkeys(dict_1_keys_set)
frozendict_class.fromkeys(dict_1_keys_set, 1)
repr(fd_1)
fd_1 | dict_2
hash(fd_1)

for x in fd_1:
    pass


for x in fd_1.keys():
    pass


for x in fd_1.values():
    pass


for x in fd_1.items():
    pass


try:
    hash(fd_unashable)
except TypeError:
    pass

frozendict_class(dict_1)
frozendict_class(dict_3)
frozendict_class()
frozendict_class({})
frozendict_class([])
frozendict_class({}, **{})
frozendict_class(**dict_1)
frozendict_class(dict_1, **dict_2)
frozendict_class(fd_1)
fd_1.copy()
fd_1 == dict_1
fd_1 == fd_1
pickle.loads(pickle.dumps(fd_1))
frozendict_class(dict_1_items)
fd_1.keys()
fd_1.values()
fd_1.items()
frozendict_class.fromkeys(dict_1)
frozendict_class.fromkeys(dict_1, 1)
frozendict_class.fromkeys(dict_1_keys)
frozendict_class.fromkeys(dict_1_keys, 1)
frozendict_class.fromkeys(dict_1_keys_set)
frozendict_class.fromkeys(dict_1_keys_set, 1)
repr(fd_1)
fd_1 | dict_2
hash(fd_1)

for x in fd_1:
    pass


for x in fd_1.keys():
    pass


for x in fd_1.values():
    pass


for x in fd_1.items():
    pass


try:
    hash(fd_unashable)
except TypeError:
    pass
```
