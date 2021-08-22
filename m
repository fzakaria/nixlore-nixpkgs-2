From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.seaborn: 0.11.1 -> 0.11.2
Date: Sun, 22 Aug 2021 16:34:30 +0000
Message-ID: <135275.c903295392@nixpkgs.nixlore.dev>
In-Reply-To: <135275@nixpkgs.nixlore.dev>
References: <135275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135275#issuecomment-903295392
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to cause `pycm` to fail its tests on macos 10.15:

```
Test/function_test.py /nix/store/fmk8ly92lckj61n07mllf7jmd9sk94c5-bash-4.4-p23/bin/sh: osascript: command not found
/nix/store/fmk8ly92lckj61n07mllf7jmd9sk94c5-bash-4.4-p23/bin/sh: osascript: command not found
F                                                  [ 33%]
Test/output_test.py .                                                    [ 44%]
Test/overall_test.py .                                                   [ 55%]
Test/plot_test.py .                                                      [ 66%]
Test/verified_test.py .                                                  [ 77%]
Test/warning_test.py .                                                   [ 88%]
pycm/pycm_obj.py .                                                       [100%]

=================================== FAILURES ===================================
___________________________ [doctest] function_test ____________________________
162 116-TOP
163 117-TP
164 118-TPR
165 119-TPR Macro
166 120-TPR Micro
167 121-Y
168 122-Zero-one Loss
169 123-dInd
170 124-sInd
171 >>> online_help("J")
Expected nothing
Got:
    Error in online help

/private/tmp/nix-build-python3.8-pycm-3.2.drv-0/source/Test/function_test.py:171: DocTestFailure
```
