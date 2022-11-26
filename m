From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sat, 26 Nov 2022 22:29:09 +0000
Message-ID: <201997.c1328124164@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328124164
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I push my changes to your branch? I always get `Permission to risicle/nixpkgs.git denied to tricktron.`

The build fails after 9.68 hours! with:
```console
[31m[1mERROR: [0m/private/tmp/nix-build-tensorflow-2.10.1.drv-0/source/tensorflow/tools/lib_package/BUILD:137:8: Executing genrule //tensorflow/tools/lib_package:clicenses_generate failed: (Exit 126): bash failed: error executing command /nix/store/3hbyyikz32zlpkw2csqp1gry6qpniapw-bash-5.1-p16/bin/bash -c ... (remaining 1 argument skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
/nix/store/3hbyyikz32zlpkw2csqp1gry6qpniapw-bash-5.1-p16/bin/bash: tensorflow/tools/lib_package/concat_licenses.sh: /usr/bin/env: bad interpreter: Operation not permitted
[32mINFO: [0mElapsed time: 34856.561s, Critical Path: 183.20s
[32mINFO: [0m30148 processes: 12582 internal, 17566 processwrapper-sandbox.
[31m[1mFAILED:[0m Build did NOT complete successfully
```

So I guess we need to patch the hardcoded path in `tensorflow/tools/lib_package/concat_licenses.sh: /usr/bin/env` as well.

But waiting another 9.5 hours is a bit annoying...
