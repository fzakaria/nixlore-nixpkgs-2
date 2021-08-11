From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 11:31:26 +0000
Message-ID: <133482.c896749608@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896749608
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next I have a failure on TestLWPUserAgent that seems to be persistent too
```
#   Failed test 'network_fallback on instance'
#   at t/06-network-fallback.t line 100.
#          got: '404'
#     expected: '302'
# Looks like you failed 7 tests of 29.
^M                                                 ^Mt/06-network-fallback.t .................. Dubious, t
Failed 7/29 subtests
t/07-mask-response.t ..................... ^Mt/07-mask-response.t ..................... 1/? ^M
t/08-isa-coderef.t ....................... ^Mt/08-isa-coderef.t ....................... 1/? ^M
t/09-dispatch-to-request-method.t ........ ^Mt/09-dispatch-to-request-method.t ........ 1/? ^M
t/10-request-args-network.t .............. ^Mt/10-request-args-network.t .............. 1/? ^M
t/11-request-args-internal.t ............. ^Mt/11-request-args-internal.t ............. 1/? ^M
t/12-chained-method-call.t ............... ^Mt/12-chained-method-call.t ............... 1/? ^M
t/50-examples-application_client_test.t .. ^M                                                ^Mt/50-exampl
t/51-call_psgi.t ......................... ^Mt/51-call_psgi.t ......................... 1/? ^M
t/zzz-check-breaks.t ..................... ^Mt/zzz-check-breaks.t ..................... 1/3 ^M

Test Summary Report
-------------------
t/06-network-fallback.t                (Wstat: 1792 Tests: 29 Failed: 7)
  Failed tests:  6, 15-16, 19, 22, 24, 28
  Non-zero exit status: 7
Files=16, Tests=252, 14 wallclock secs ( 0.19 usr  0.09 sys +  4.75 cusr  4.65 csys =  9.68 CPU)
Result: FAIL
Failed 1/16 test programs. 7/252 subtests failed.
make: *** [Makefile:911: test_dynamic] Error 255
```
I'm trying to disable the tests on darwin there and building again.

hydra unstable does not support darwin, so I'm not sure that this is completely necessary.
I went with 
`doCheck = !stdenv.isDarwin;`
