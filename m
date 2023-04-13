From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc wrapper passes incorrectly escaped arguments to clang
Date: Thu, 13 Apr 2023 16:53:31 +0000
Message-ID: <226034.c1507287584@nixpkgs.nixlore.dev>
In-Reply-To: <226034@nixpkgs.nixlore.dev>
References: <226034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226034#issuecomment-1507287584
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comes from `cc-wrapper`'s use of `printf "%q"` when using response files:
https://github.com/NixOS/nixpkgs/blob/cf4b4ea59039b689f11413dccacff7b19a6e7e91/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L229-L232

(for those following along at home: while by no means a "fix", setting `NIX_CC_USE_RESPONSE_FILE=0` should make the issue in the OP go away)

`printf "%q"` opts to encode tabs in a way that bash understands (`$'\t'`) but compilers like clang and friends do not:
```console
❯ printf '%q\n' '-DTEST="        "'                                                                                                
-DTEST=\"$'\t'\"

❯ echo '-DTEST="        "'        
-DTEST="        "
```

----

We've used `printf "%q"` for response files from the start: #112449

The "obvious" fix here is to [use `%b`](https://www.man7.org/linux/man-pages/man1/printf.1.html) instead of `%q` (interprets escape sequences) but I am not sure if this will break other stuff. For example this will handle tabs correctly but won't escape quotes/spaces and I'm not sure how this will interact with tools that consume response files:
```console
❯ printf '%b\n' '-DTEST="       "'
-DTEST="        "
```
(will this be parsed as one command by clang?)

----

Regardless of what fix we choose to go with it'd be great to get this added to the [`cc-wrapper` tests](https://github.com/NixOS/nixpkgs/blob/f0a2e06ad29cac466635d746178c11b828e50224/pkgs/test/cc-wrapper/default.nix#L1-L2)!

Unless someone beats me to it, I'll try swapping out the `%q` for a `%b` next week and seeing what breaks.
