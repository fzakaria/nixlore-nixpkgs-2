From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sat, 24 Dec 2022 15:52:50 +0000
Message-ID: <197222.c1364548259@nixpkgs.nixlore.dev>
In-Reply-To: <197222@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#issuecomment-1364548259
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you see what is wrong with the builds? Does ofborg leave logs around? I will re-test everything through `nixpkgs-review` during the day. I swear everything worked fine on my machine. I have to track down the impurity.

I am seeing
```
error: builder for '/nix/store/520ivga7ad703vp5zy50nxjb38g7vb6s-python3.10-mip-1.14.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       > test/dbft_test.py ..........                                             [  1%]
       > test/examples_test.py ........................                           [  6%]
       > test/mip_files_test.py ................................................. [ 15%]
       > ............                                                             [ 17%]
       > test/mip_test.py .........................                               [ 22%]
       > test/numpy_test.py ..                                                    [ 22%]
       > test/rcpsp_test.py ..................................................... [ 32%]
       > ........................................................................ [ 45%]
       > client_loop: send disconnect: Broken pipe
       For full logs, run 'nix log /nix/store/520ivga7ad703vp5zy50nxjb38g7vb6s-python3.10-mip-1.14.1.drv'.
error: unexpected end-of-file
error: builder for '/nix/store/ar0g3yz9fk8849427nbsf851wdrpl4dx-python3.9-mip-1.14.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       > test/dbft_test.py ..........                                             [  1%]
       > test/examples_test.py ........................                           [  6%]
       > test/mip_files_test.py ................................................. [ 15%]
       > ............                                                             [ 17%]
       > test/mip_test.py .........................                               [ 22%]
       > test/numpy_test.py ..                                                    [ 22%]
       > test/rcpsp_test.py ..................................................... [ 32%]
       > ........................................................................ [ 45%]
       > client_loop: send disconnect: Broken pipe
       For full logs, run 'nix log /nix/store/ar0g3yz9fk8849427nbsf851wdrpl4dx-python3.9-mip-1.14.1.drv'.
error: 2 dependencies of derivation '/nix/store/xdjd6ksr3is45ik4m1gdgf217ksyny3z-review-shell.drv' failed to build
```

It may be transient.
