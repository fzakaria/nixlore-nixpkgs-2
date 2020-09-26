From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Sat, 26 Sep 2020 15:25:19 +0000
Message-ID: <97479.c699509677@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-699509677
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit late and don't know if this is the right place as I am new to ZHF but I had a look at some darwin packages with the help of `nixpkgs-review-tools`:
| Name |Count |Builds Locally|Builds on Hydra |Action Needed|
|:---:|:---:|:---:|:---:|:---:|
| python38-curio-1.2  | 112  | :heavy_check_mark: | :heavy_check_mark:  | :white_check_mark: #98927 |
| qtbase-5.14.2  | 95  | :x: | :x: [Cannot find feature sdk](https://hydra.nixos.org/build/127852566/nixlog/1)  | @eqyiel https://github.com/eqyiel/nixpkgs/commit/50c2b5fd030459ff9508f65e9ffdebad0de36a63 has a WIP that removes the `usr/bin/xcodebuild` impurities. Unfortunately it needs at least the 10.13 sdk. See https://github.com/NixOS/nixpkgs/issues/95199 for more details. @matthewbauer Would now be a good time to upgrade the sdk? Probably that is too much work but is it possible to have multiple apple sdk versions?  |
| qtbase-5.15.0  | 47 |  :x:  | [use of undeclared identifier](https://hydra.nixos.org/build/127852456/nixlog/1) | not looked at maybe the 5.14.2 actions fix this too |
| python3.7-notebook-6.1.3 | 40 | :heavy_check_mark: | :heavy_check_mark: |  :white_check_mark: #98621 |
| python3.8-notebook-6.1.3 | 38 | :heavy_check_mark: | :heavy_check_mark: | :white_check_mark: #98621 |
| python3.8-fsspec-0.7.4 | 27  | :heavy_check_mark:  | :x: [def test_modified fails](https://hydra.nixos.org/build/127616561/nixlog/1)  | I disabled the one failing test in this backport #98987 for review |
| python3.8-fs-2.4.11 | 18 | :x: | :x: [resource tracker cannot free resource](https://hydra.nixos.org/build/127596705/nixlog/1) | Seems to be a multiprocessing issue with python 3.8.5 on macosx as it works with python37. I opened an issue here https://github.com/PyFilesystem/pyfilesystem2/issues/430 and disabled the tests in this pr https://github.com/NixOS/nixpkgs/pull/98619 which is open for review too. |
