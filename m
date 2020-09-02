From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: unbreak
Date: Wed, 02 Sep 2020 13:50:30 +0000
Message-ID: <96883.c685750724@nixpkgs.nixlore.dev>
In-Reply-To: <96883@nixpkgs.nixlore.dev>
References: <96883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96883#issuecomment-685750724
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual test failing is here: 
>   FAILED cirq/ion/convert_to_ion_gates_test.py::test_convert_to_ion_gates - ass...

Which is not a benchmark, and is sort of relevant to my use case for this package, which is why I'm hesitant to disable it entirely.
https://github.com/quantumlib/Cirq/blob/62ef7f7a26cf6e4c5a64359f5bbe47c0cb2765e8/cirq/ion/convert_to_ion_gates_test.py#L39

Disabling benchmarks cuts about 30 seconds off the build time, so I'll do that (but separate from above).
