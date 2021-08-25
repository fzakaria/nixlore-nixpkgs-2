From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.10.3 -> unstable-2021-08-13
Date: Wed, 25 Aug 2021 22:21:15 +0000
Message-ID: <135659.c905915542@nixpkgs.nixlore.dev>
In-Reply-To: <135659@nixpkgs.nixlore.dev>
References: <135659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135659#issuecomment-905915542
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm providing `libiconv` gets it a step further but it still fails multiple tests when trying to pickle ... something:
```_____________ TestTokenizer.test_multiprocessing_with_parallelism ______________

self = <tests.bindings.test_tokenizer.TestTokenizer object at 0x13143fb80>

    def test_multiprocessing_with_parallelism(self):   
        tokenizer = Tokenizer(BPE())
>       multiprocessing_with_parallelism(tokenizer, False)

tests/bindings/test_tokenizer.py:393:
...

...
obj = <Process name='Process-1' parent=94944 initial>  
file = <_io.BytesIO object at 0x13171d180>, protocol = None

    def dump(obj, file, protocol=None):
        '''Replacement for pickle.dump() using ForkingPickler.'''
>       ForkingPickler(file, protocol).dump(obj)
E       AttributeError: Can't pickle local object 'multiprocessing_with_parallelism.<locals>.encode'
```
