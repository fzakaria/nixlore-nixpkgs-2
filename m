From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: switch to python3
Date: Sat, 23 Apr 2022 12:38:14 +0000
Message-ID: <169684.c1107464991@nixpkgs.nixlore.dev>
In-Reply-To: <169684@nixpkgs.nixlore.dev>
References: <169684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169684#issuecomment-1107464991
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this only fails on x86_64-darwin. When I use `nix develop` and run `make` manually, I get the following (more descriptive, maybe) error.

```
$ make
 GEN    deps/.hex/cache.ets
{"init terminating in do_boot",{{badmatch,{error,{file_error,"deps/.hex/cache.ets",eacces}}},[{erl_eval,expr,5,[{file,"erl_eval.erl"},{line,450}]},{erl_eval,exprs,5,[{file,"erl_eval.erl"},{line,123}]},{init,start_it,1,[]},{init,start_em,1,[]},{init,do_boot,3,[]}]}}
init terminating in do_boot ({{badmatch,{error,{file_error,[_],eacces}}},[{erl_eval,expr,5,[{_},{_}]},{erl_eval,exprs,5,[{_},{_}]},{init,start_it,1,[]},{init,start_em,1,[]},{init,do_boot,3,[]}]})

Crash dump is being written to: erl_crash.dump...make: *** [Makefile:61: deps/.hex/cache.ets] Error 1
```
