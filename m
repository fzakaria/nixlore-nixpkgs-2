From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sun, 18 Oct 2020 14:06:38 +0000
Message-ID: <100823.c711172845@nixpkgs.nixlore.dev>
In-Reply-To: <100823@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#issuecomment-711172845
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm reverting the use of `pytestCheckHook` due to the two issues above:
* `pysam` detecting how its loaded and raising an exception when loaded by `pytest` launched with `python -m pytest`.
* `disableTests` ignoring more tests than the failing ones (52 instead of 11).

I'll revisit this in the future if `pytestCheckHook` adds additional mechanisms to customize how tests are executed.
