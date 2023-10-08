From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Sun, 08 Oct 2023 18:15:23 +0000
Message-ID: <258328.c1752121616@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1752121616
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipped `klee` with `--skip-package-regex "klee"` because it's been over 12 hours and `checkPhase` is still not finished.
The `torchWithRocm` failure seem to be specific to python-3.11, something to do with `setuptools` not being found.
Shouldn't be a problem as long as you use normal `python3Packages` and AFAIK is out-of-scope for this PR.

Note: I'm pretty sure I can just add `setuptools` to the `nativeBuildInputs`, but given that it's apparently not available in python-3.11 I'm hesitant to do so.
