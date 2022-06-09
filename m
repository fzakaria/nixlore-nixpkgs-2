From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mle: 1.4.3 -> 1.5.0
Date: Thu, 09 Jun 2022 13:18:43 +0000
Message-ID: <175327.c1151109272@nixpkgs.nixlore.dev>
In-Reply-To: <175327@nixpkgs.nixlore.dev>
References: <175327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175327#issuecomment-1151109272
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on darwin:
```
...
mle> TEST test_browse.sh
mle>   SKIP tree not in PATH
...
mle> Passed 75 out of 76 tests
mle> make[1]: *** [Makefile:2: all] Error 1
mle> make[1]: Leaving directory '/private/tmp/nix-build-mle-1.5.0.drv-0/source/tests'
mle> make: *** [Makefile:50: test] Error 2
```

After adding `tree` to checkInputs:
```
...
mle> TEST test_bline_insert
mle>   OK   nl
mle>   OK   my
mle>   OK   bol
mle>   OK   eol
mle>   OK   oob
mle>   ERR  0wv expected=7 observed=8
...
mle> TEST test_browse.sh
mle>   ERR  nonzero_exit_code=132
...
mle> Passed 74 out of 76 tests
mle> make[1]: *** [Makefile:2: all] Error 1
```
