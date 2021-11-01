From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: 3.4.0 -> 3.4.1, libressl_3_2: 3.2.5 -> 3.2.7, fix generated pkg-config files
Date: Mon, 01 Nov 2021 23:01:58 +0000
Message-ID: <142232.c956823236@nixpkgs.nixlore.dev>
In-Reply-To: <142232@nixpkgs.nixlore.dev>
References: <142232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142232#issuecomment-956823236
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What output does the `patchShebangs` line give you?

```
patching script interpreter paths in tests/
tests/testssl: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/ssltest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/evptest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/keypairtest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/pidwraptest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/servertest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/testenc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/pq_test.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/rfc5280time_small.test: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/testdsa.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/testrsa.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/aeadtest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/arc4randomforktest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/ocsptest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/tlstest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
tests/dtlstest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mc1h4lr8z5n6ih27q69pigjn32m6i88p-bash-5.1-p8/bin/sh"
```

Also, I noticed that `/private/tmp/nix-build-libressl-3.4.0.drv-0/` has a file `.sandbox.sb` with content:
```
(version 1)
(import "sandbox-minimal.sb")
```
(even though I don't have sandbox enabled).
