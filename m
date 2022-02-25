From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tifffile` build failure on x86_64-linux as of `cfcfea5d`
Date: Fri, 25 Feb 2022 18:55:35 +0000
Message-ID: <161810.c1051110842@nixpkgs.nixlore.dev>
In-Reply-To: <161810@nixpkgs.nixlore.dev>
References: <161810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161810#issuecomment-1051110842
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like another tifffile failure:
```
2022-02-25T10:08:07.7267313Z error: builder for '/nix/store/hbbljss5hmxkx80ni3gybdk4adkvp544-python3.9-tifffile-2022.2.9.drv' failed with exit code 137;
2022-02-25T10:08:07.7270827Z        last 10 log lines:
2022-02-25T10:08:07.7274175Z        > ........................................................................ [ 75%]
2022-02-25T10:08:07.7274537Z        > ........................................................................ [ 77%]
2022-02-25T10:08:07.7277351Z        > ........................................................................ [ 79%]
2022-02-25T10:08:07.7281463Z        > ........................................................................ [ 81%]
2022-02-25T10:08:07.7284522Z        > ............................................................ssssssssssss [ 83%]
2022-02-25T10:08:07.7285048Z        > ssssssssssssssssssssssssssssssssssssssssssssssss........................ [ 85%]
2022-02-25T10:08:07.7288360Z        > .............................................................x.x.x.x.x.x [ 87%]
2022-02-25T10:08:07.7288772Z        > .x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x.x [ 89%]
2022-02-25T10:08:07.7291503Z        > ....s...sss......................ssssssssssss..................ssssssss. [ 92%]
2022-02-25T10:08:07.7299022Z        > .sssssssssss...ss...............................s.........s....s...../nix/store/r4xnq7cnjw20plycbqdl56988f5k3a0r-pytest-check-hook/nix-support/setup-hook: line 53:   185 Killed                  /nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9 -m pytest -k "not test_class_omexml and not test_write_ome and not test_write_predictor"
```
anyone have any idea why the builder keeps getting killed? Does tifffile's test suite try to use lot of memory or something?
