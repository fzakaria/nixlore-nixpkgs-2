From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonstreams: 0.5.0 -> 0.6.0
Date: Thu, 10 Jun 2021 06:52:48 +0000
Message-ID: <126450.r680404353@nixpkgs.nixlore.dev>
In-Reply-To: <126450@nixpkgs.nixlore.dev>
References: <126450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126450#pullrequestreview-680404353
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/126450#issuecomment-858360280)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-126450/results/python38Packages.jsonstreams/lib/python3.8/site-packages]$ python
Python 3.8.9 (default, Apr  2 2021, 11:20:07) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import jsonstreams
>>> mylist = list(range(10))
>>> mydict = {a: b for a in range(10) for b in 'abcdefghij'}
>>> with jsonstreams.Stream(jsonstreams.Type.OBJECT, filename='foo') as s:
...     s.write('list', mylist)
...     s.write('dict', mydict)
... 
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/f8rs8knfydlr1wx2543rqqcciix15gv5-python3.8-jsonstreams-0.6.0/lib/python3.8/site-packages/jsonstreams/__init__.py", line 581, in __init__
    self.__fd = fd or open(filename, 'w')
OSError: [Errno 30] Read-only file system: 'foo'
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
