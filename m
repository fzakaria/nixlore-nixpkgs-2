From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.16.1 -> 1.24.0
Date: Tue, 18 Oct 2022 21:40:41 +0000
Message-ID: <196652.c1283038540@nixpkgs.nixlore.dev>
In-Reply-To: <196652@nixpkgs.nixlore.dev>
References: <196652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196652#issuecomment-1283038540
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of `nix run nixpkgs#nixpkgs-review rev HEAD`:
```
15 packages updated:
asio (1.16.1 → 1.24.0) hpx jami-client-qt jami-daemon jami-daemon linuxsampler nrfutil nuraft opendht openvpn3 pc-ble-driver pynitrokey python3.10-pc-ble-driver-py python3.9-pc-ble-driver-py snapcast

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/tobim/.cache/nixpkgs-review/rev-7a0dca813831ff7d899e15e503b247a121a774b5/build.nix
note: keeping build directory '/tmp/nix-build-python3.10-spsdk-1.6.3.drv-0'
error: builder for '/nix/store/0i3aqj6sy5wl5mrplbl2pgls42sjgc52-python3.10-spsdk-1.6.3.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: jinja2 in /nix/store/iqplvfk9dllibgwvb6k8dic3a73qhgjm-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from spsdk==1.6.3) (3.1.2)
       > Requirement already satisfied: pylink-square in /nix/store/shxay4bwdjnlp3rs166w3a1aazfs409k-python3.10-pylink-square-0.14.2/lib/python3.10/site-packages (from spsdk==1.6.3) (0.14.2)
       > Requirement already satisfied: pycryptodome<4,>=3.9.3 in /nix/store/mr9qjy063hllc2iff04xd190w7hxxzaq-python3.10-pycryptodome-3.15.0/lib/python3.10/site-packages (from spsdk==1.6.3) (3.15.0)
       > Requirement already satisfied: sly==0.4 in /nix/store/frb9wa42giwvfyia744lzqppfkhvy7b0-python3.10-sly-0.4/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4)
       > Requirement already satisfied: bitstring<3.2,>=3.1 in /nix/store/iffpnlnffj8i295crki43ba2m4xajqxv-python3.10-bitstring-3.1.9/lib/python3.10/site-packages (from spsdk==1.6.3) (3.1.9)
       > Requirement already satisfied: hexdump~=3.3 in /nix/store/0fcvw7y7daax1lw8migsh05hii5w7gx7-python3.10-hexdump-3.3/lib/python3.10/site-packages (from spsdk==1.6.3) (3.3)
       > Requirement already satisfied: colorama<1,>=0.4.4 in /nix/store/rbjad46yapk58v0rb2lh8bzi8s06h745-python3.10-colorama-0.4.5/lib/python3.10/site-packages (from spsdk==1.6.3) (0.4.5)
       > ERROR: Could not find a version that satisfies the requirement bincopy<17.11 (from spsdk) (from versions: none)
       > ERROR: No matching distribution found for bincopy<17.11
       > 
       For full logs, run 'nix log /nix/store/0i3aqj6sy5wl5mrplbl2pgls42sjgc52-python3.10-spsdk-1.6.3.drv'.
note: keeping build directory '/tmp/nix-build-nrfutil-6.1.6.drv-0'
error: builder for '/nix/store/w6484nzv6h3a7kxpxf4lb58f8zhwil0c-nrfutil-6.1.6.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./nrfutil-6.1.6-py3-none-any.whl
       > Requirement already satisfied: intelhex in /nix/store/8wignf8wq8jqsvjqxp3x52kp2jg9987v-python3.10-intelhex-2.3.0/lib/python3.10/site-packages (from nrfutil==6.1.6) (2.3.0)
       > ERROR: Could not find a version that satisfies the requirement protobuf<4.0.0,>=3.17.3 (from nrfutil) (from versions: none)
       > ERROR: No matching distribution found for protobuf<4.0.0,>=3.17.3
       > 
       For full logs, run 'nix log /nix/store/w6484nzv6h3a7kxpxf4lb58f8zhwil0c-nrfutil-6.1.6.drv'.
error: 2 dependencies of derivation '/nix/store/fxdqx575j35idsnk1mgr6cy5b9wvgsxw-pynitrokey-0.4.27.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2wn6kam6g4041g0ldrn57m20j13dcphk-review-shell.drv' failed to build
1 package marked as broken and skipped:
ring-daemon

2 packages failed to build:
nrfutil pynitrokey

12 packages built:
asio hpx jami-client-qt jami-daemon linuxsampler nuraft opendht openvpn3 pc-ble-driver python310Packages.pc-ble-driver-py python39Packages.pc-ble-driver-py snapcast
```
