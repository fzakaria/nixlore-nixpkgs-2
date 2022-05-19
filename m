From: "srpdt" <srpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.strings.toInt fails with zero padded integers
Date: Thu, 19 May 2022 14:23:17 +0000
Message-ID: <173228.c1131768195@nixpkgs.nixlore.dev>
In-Reply-To: <173228@nixpkgs.nixlore.dev>
References: <173228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173228#issuecomment-1131768195
X-GitHub-Login: srpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by a change in the implementation of `builtins.fromJSON` in Nix 2.4 (https://github.com/NixOS/nix/pull/3307). The new parser no longer accepts integers with leading zeroes (as per the JSON standard).

In Nix 2.3.11 repl:
```
nix-repl> builtins.fromJSON "0123"
123
```
In Nix 2.5.0 repl:
```
nix-repl> builtins.fromJSON "0123"
error: [json.exception.parse_error.101] parse error at line 1, column 4: syntax error while parsing value - unexpected number literal; expected end of input
```
