From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Mon, 28 Jun 2021 17:32:56 +0000
Message-ID: <127736.c869877535@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-869877535
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for information, there is one error after that, where I'm not really sure what is happening
```
+ '[' -d '/nix/store/izmjbqg7a2ysam4v411n0wfwphhl7pa9-libtool-2.4.6-lib/include' ']'
+ '[' -d '/nix/store/izmjbqg7a2ysam4v411n0wfwphhl7pa9-libtool-2.4.6-lib/Library/Frameworks' ']'
  NIX_CC_USE_RESPONSE_FILE=0 "$CC" -std=c99 -O3 -o "expand-response-params" expand-response-params.c
                             ^
[ eval at line 1378 of /nix/store/dzlq0ss3p2c3nn9snbdm6agnp51sxc4h-bootstrap-stage3-stdenv-darwin/setup ]:1378: fatal: Exiting with status 2 (command in PID 74630)
```

we can leave that for the next PR I thing.

Actually looking at the log there is a little more information

```
+ eval $'NIX_CC_USE_RESPONSE_FILE=0 "$CC" -std=c99 -O3 -o "expand-response-params" expand-response-params.
+ clang '-std=c99' -O3 -o expand-response-params expand-response-params.c
/nix/store/4yxxlvar2l98yswwscgg1pzv17g8ivps-bootstrap-stage0-clang-wrapper-7.1.0/nix-support/utils.bash: line 117: declare: -g: invalid option
declare: usage: declare [-afFirtx] [-p] [name[=value] ...]
  NIX_CC_USE_RESPONSE_FILE=0 "$CC" -std=c99 -O3 -o "expand-response-params" expand-response-params.c
                             ^
[ eval at line 1378 of /nix/store/dzlq0ss3p2c3nn9snbdm6agnp51sxc4h-bootstrap-stage3-stdenv-darwin/setup ]:
          eval "${!curPhase:-$curPhase}"
```
