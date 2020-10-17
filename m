From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sat, 17 Oct 2020 21:01:45 +0000
Message-ID: <100823.c711079946@nixpkgs.nixlore.dev>
In-Reply-To: <100823@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#issuecomment-711079946
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also got this failure while reviewing #100654 but @jonringer reported success there.
> The build also includes `pysam` in `pythonImportCheck` so I don't understand why it worked. I assumed it was some misconfiguration on my side. This was also the reason why I decided to try to enable the tests here.

sometimes if you have a local directory with the module name, `./pysam/`, python will prefer to attempt to import from there, however, that's generally not what you want.

usually I do something like:
```
  preCheck = ''
    rm -r pysam
  '';
```
