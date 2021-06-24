From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: remove references to stdenv.cc.cc
Date: Thu, 24 Jun 2021 07:15:30 +0000
Message-ID: <127405.c867400194@nixpkgs.nixlore.dev>
In-Reply-To: <127405@nixpkgs.nixlore.dev>
References: <127405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127405#issuecomment-867400194
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following after a recent update, which I think can be related.
```console
$ raku
Unhandled exception: Missing or wrong version of dependency 'gen/moar/stage2/NQPHLL.nqp' (from 'gen/moar/Pod.nqp')
   at <unknown>:1  (/nix/store/0pya04x5ai8ny7nrma21hq7xazz830py-rakudo-2021.06/share/perl6/lib/Perl6/Pod.moarvm:<dependencies+deserialize>)
 from src/vm/moar/ModuleLoader.nqp:47  (/nix/store/3aj7z6nrs0k8r6i07cfv43q5siamapfd-nqp-2021.06/share/nqp/lib/ModuleLoader.moarvm:)
 from src/vm/moar/ModuleLoader.nqp:40  (/nix/store/3aj7z6nrs0k8r6i07cfv43q5siamapfd-nqp-2021.06/share/nqp/lib/ModuleLoader.moarvm:load_module)
 from <unknown>:1  (/nix/store/0pya04x5ai8ny7nrma21hq7xazz830py-rakudo-2021.06/share/perl6/lib/Perl6/Actions.moarvm:<dependencies+deserialize>)
 from src/vm/moar/ModuleLoader.nqp:47  (/nix/store/3aj7z6nrs0k8r6i07cfv43q5siamapfd-nqp-2021.06/share/nqp/lib/ModuleLoader.moarvm:)
 from src/vm/moar/ModuleLoader.nqp:40  (/nix/store/3aj7z6nrs0k8r6i07cfv43q5siamapfd-nqp-2021.06/share/nqp/lib/ModuleLoader.moarvm:load_module)
 from <unknown>:1  (/nix/store/0pya04x5ai8ny7nrma21hq7xazz830py-rakudo-2021.06/share/perl6/lib/Perl6/Grammar.moarvm:<dependencies+deserialize>)
 from src/vm/moar/ModuleLoader.nqp:47  (/nix/store/3aj7z6nrs0k8r6i07cfv43q5siamapfd-nqp-2021.06/share/nqp/lib/ModuleLoader.moarvm:)
 from src/vm/moar/ModuleLoader.nqp:40  (/nix/store/3aj7z6nrs0k8r6i07cfv43q5siamapfd-nqp-2021.06/share/nqp/lib/ModuleLoader.moarvm:load_module)
 from <unknown>:1  (/nix/store/0pya04x5ai8ny7nrma21hq7xazz830py-rakudo-2021.06/share/perl6/runtime/perl6.moarvm:<dependencies+deserialize>)
```
Edit: or it could be GH-127525 which updated to 2021.06, but I remember it working properly.
