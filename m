From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Mon, 19 Feb 2018 10:10:03 +0000
Message-ID: <191128.c1246030394@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You found another bad expression :-D
```
nix-build -E 'with import <nixpkgs> {}; 
                        fetchFromGitHub {
                            owner = "bitcoinunlimited";
                            repo = "bitcoinunlimited";
                            rev = "v1.0.2.0";
                            sha256 = "17cmy0s1908s2rqs0zwr05f3541nqm2pg08n2xn97g2k3yimdg5q";
                        }'
these derivations will be built:
  /nix/store/hp5hbwz4i9mqazxbcgk2kl7kxvmimqml-bitcoinunlimited-v1.0.2.0-src.drv
building path(s) ‘/nix/store/vliwfr87qw9rgmjxy6rfz0zcynazfv6z-bitcoinunlimited-v1.0.2.0-src’

trying https://github.com/bitcoinunlimited/bitcoinunlimited/archive/v1.0.2.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   143    0   143    0     0    143      0 --:--:-- --:--:-- --:--:--   255
100 6932k  100 6932k    0     0   173k      0  0:00:40  0:00:40 --:--:--  113k
unpacking source archive /tmp/nix-build-bitcoinunlimited-v1.0.2.0-src.drv-0/v1.0.2.0.tar.gz
output path ‘/nix/store/vliwfr87qw9rgmjxy6rfz0zcynazfv6z-bitcoinunlimited-v1.0.2.0-src’ has r:sha256 hash ‘0v8gkjwl9ivqkq2gj03gsw4syirwnmgb2mrvix7700cnb3xghzbn’ when ‘17cmy0s1908s2rqs0zwr05f3541nqm2pg08n2xn97g2k3yimdg5q’ was expected
error: build of ‘/nix/store/hp5hbwz4i9mqazxbcgk2kl7kxvmimqml-bitcoinunlimited-v1.0.2.0-src.drv’ failed
```
