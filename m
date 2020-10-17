From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sat, 17 Oct 2020 20:50:38 +0000
Message-ID: <100823.c711078751@nixpkgs.nixlore.dev>
In-Reply-To: <100823@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#issuecomment-711078751
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can any of you test if the current commit succeeds on your end?
I applied the changes suggested above and I started getting:
```
    import pysam
pysam/__init__.py:5: in <module>
    from pysam.libchtslib import *
E   ModuleNotFoundError: No module named 'pysam.libchtslib'
```
I also got this failure while reviewing #100654 but @jonringer reported success there.
The build also includes `pysam` in `pythonImportCheck` so I don't understand why it worked. I assumed it was some misconfiguration on my side. This was also the reason why I decided to try to enable the tests here.

I now also made pysam use the nixpkgs `htslib` instead of the bundled one, but the error was already present before this change.
