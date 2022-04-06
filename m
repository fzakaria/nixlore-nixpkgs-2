From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.apache-beam` build failure on x86_64-linux as of `e29253ad`
Date: Wed, 06 Apr 2022 02:40:51 +0000
Message-ID: <167445.c1089697865@nixpkgs.nixlore.dev>
In-Reply-To: <167445@nixpkgs.nixlore.dev>
References: <167445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167445#issuecomment-1089697865
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is root caused by an apache-beam failure:
```
error: builder for '/nix/store/mqxcybkqsqfyn3hl6szzbgisnlq0jlkl-python3.9-apache-beam-2.36.0.drv' failed with exit code 1;
[1890](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1890)
       last 10 log lines:
[1891](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1891)
       > Removing setuptoolsCheckPhase
[1892](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1892)
       > unpacking sources
[1893](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1893)
       > unpacking source archive /nix/store/wjisvsaib4aqvc9hb3ipiasrdzclc4mc-source
[1894](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1894)
       > source root is source/sdks/python
[1895](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1895)
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/sdks/python/tox.ini
[1896](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1896)
       > patching sources
[1897](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1897)
       > applying patch /nix/store/2yp8hlrs5607abnkg476aha1pnwmyn1k-relax-deps.patch
[1898](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1898)
       > patching file setup.py
[1899](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1899)
       > Hunk #1 FAILED at 136.
[1900](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1900)
       > 1 out of 1 hunk FAILED -- saving rejects to file setup.py.rej
[1901](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1901)
       For full logs, run 'nix log /nix/store/mqxcybkqsqfyn3hl6szzbgisnlq0jlkl-python3.9-apache-beam-2.36.0.drv'.
[1902](https://github.com/samuela/nixpkgs-upkeep/runs/5842877108?check_suite_focus=true#step:11:1902)
```
