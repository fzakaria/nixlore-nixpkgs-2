From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.topydo: Don't fail build on tests
Date: Wed, 16 Sep 2020 20:38:15 +0000
Message-ID: <98110.c693652179@nixpkgs.nixlore.dev>
In-Reply-To: <98110@nixpkgs.nixlore.dev>
References: <98110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98110#issuecomment-693652179
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One failing test has been reported multiple times upstream without result

Does it not work doing a

```
  substituteInPlace tests/test_something.py --replace 'test_foo_bar' 'dont_test_foo_bar'
```

? 

Many test runners detect their tests through the naming scheme.

(In fact, are you actually sure you _need_ to use `green` at all? They look like pretty plain `unittest` tests which can be run a la `python -m unittest tests/`)
