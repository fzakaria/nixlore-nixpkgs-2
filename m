From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Fri, 26 Nov 2021 07:42:56 +0000
Message-ID: <147411.c979756480@nixpkgs.nixlore.dev>
In-Reply-To: <147411@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#issuecomment-979756480
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be two different errors in building the default set of extensions, one is `php81.extensions.xmlreader` and the other one is `php81.extensions.tokenizer`

The XMLreader one is already solved in #146488 by ignoring the tests, the errors I get from that one seems to be network related and it tries to use network for tests.

The real error from the tokenizer extension is the following:
```
building
build flags: -j8 -l8 SHELL=/nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8/bin/bash
make: *** No rule to make target '/build/php-8.1.0/ext/tokenizer/Zend/zend_language_parser.y', needed by '/build/php-8.1.0/ext/tokenizer/Zend/zend_language_parser.c'.  Stop.
```

No rule to make target is the key here I'd guess.
