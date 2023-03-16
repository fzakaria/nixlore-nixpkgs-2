From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc CUDA-related updates and fixes; add enableLto
Date: Thu, 16 Mar 2023 02:13:57 +0000
Message-ID: <221370.c1471176071@nixpkgs.nixlore.dev>
In-Reply-To: <221370@nixpkgs.nixlore.dev>
References: <221370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221370#issuecomment-1471176071
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review` is taking a long time and seems to be stuck building one of the last six derivations. Here's the log so far: https://gist.github.com/ConnorBaker/bb6ae8dc865672e27e3b233defca5ffa

And the failures (all of which seem unrelated):

###### Failed derivations

- [x] Mathematica_13.2.1_BNDL_LINUX.sh.drv (derivation hash: 5gr2xs65ckxmcs9axyd56mqcfrfvvsb7)
  - https://gist.github.com/bd6150f05d221c520f2cf870f22853f1
  - I don't have it in my store (or a license, if applicable)
- [x] WolframEngine_13.1.0_LINUX.sh.drv (derivation hash: pxzjd4np0yg68yxfranzhzp2f193wcv1)
  - https://gist.github.com/54a3efd6d6ad5b8ae19933dc66d286e5
  - I don't have it in my store (or a license, if applicable)
- [x] ibtws_9542.jar.drv (derivation hash: 6sfi97mppf0qfiqy79xaxqhby298dva5)
  - https://gist.github.com/6106aa4f6935479e144889b71c4ba173
  - I don't have it in my store (or a license, if applicable)
- [x] jdk-8u281-linux-x64.tar.gz.drv (derivation hash: vijjp643q981c81g57imy2d0cdw2pi1z)
  - https://gist.github.com/71c91500f1caa5ee44dd4933585bb857
  - I don't have it in my store (or a license, if applicable)
- [x] linuxx64-23.2.0.10.tar.gz.drv (derivation hash: xdpw5jy0ld7m3wc4f0sgcah2ccg9kq2k)
  - https://gist.github.com/8f36d2ce213b8260eef58ae3b5b0af86
  - I don't have it in my store (or a license, if applicable)
- [x] libarchive-3.6.2.drv (derivation hash: 448dh2vrphvp6g9savj72kwjkj1zd2n4)
  - https://gist.github.com/6d0de3d77862014f36ed016909fa84fb
  - I've had intermittent failures with `libarchive`'s `test_option_fflags` test case failing. Not sure what's causing it. In any case, unrelated to the OpenCV changes.
- [x] python3.10-terminado-0.17.1.drv (derivation hash: jd3a8j5rwilr3gs50w9x7xd6mv2mvvvd)
  - https://gist.github.com/b3fbdaa9916af4b9d3b6d6d609030884
  - Unrelated error: `terminado.management.maxterminalsreached: Cannot create more than 3 terminals`
- [x] orc-0.4.33.drv (derivation hash: q8srf5bssf2435swvi8h1jfc13a845vx)
  - https://gist.github.com/4de542f59d92067fe9893ea7ab611e5a
  - Timeout error on one of the test cases, unrelated to OpenCV
- [x] libarchive-3.6.2.drv (derivation hash: 0zdn971xpp21isi1v9q7j2n7bp8igfmv)
  - https://gist.github.com/2d832106eee7c674e4e196d64e7e1098
  - Not sure why there are two copies of `libarchive` being built, but it also fails on the `test_option_fflags` test case
- [x] xmlsec-1.2.34.drv (derivation hash: sfq1syg7vlds2vqp0byzyw93faxcjxw4)
  - https://gist.github.com/2940c21bdb02d61ef2f2fe5f689a53bb
  - Testcase failures, unrelated to OpenCV changes
- [x] openldap-2.6.4.drv (derivation hash: rwb7d44vcrlwmz901h045bs5zjdc3jql)
  - https://gist.github.com/1a04cd6d6d88ad4be2bb2117b64a335c
  - Test case timeout, unrelated to OpenCV changes
