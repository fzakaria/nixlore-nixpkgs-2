From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix depends on openssl.bin
Date: Wed, 28 Apr 2021 12:16:24 +0000
Message-ID: <120948.c828406223@nixpkgs.nixlore.dev>
In-Reply-To: <120948@nixpkgs.nixlore.dev>
References: <120948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120948#issuecomment-828406223
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yeah, maybe dev depending on bin is intended, but somewhere along the line something must be wrong - I don't think it's intended for Nix to depend on openssl.bin:
```
~/.local/src/nixpkgs $ nix why-depends -f . nix openssl.bin
/nix/store/pva2sb1i6szpc4sc9a5pbc09ag6kflk4-nix-2.3.10
╚═══lib/libnixstore.so: …eccomp-2.5.1-lib/lib:/nix/store/qfmrq5nax53dhv6kvnhx6fsqlbjq22az-aws-sdk-cpp-1.8.121/lib:/nix/st…
    => /nix/store/qfmrq5nax53dhv6kvnhx6fsqlbjq22az-aws-sdk-cpp-1.8.121
    ╚═══lib/libaws-cpp-sdk-core.so: …yjjh-curl-7.74.0/lib:/nix/store/dr03rcg6d37f0x0y088rhkh6wl7ascdy-s2n-tls-1.0.0/lib:/nix/store/p5…
        => /nix/store/dr03rcg6d37f0x0y088rhkh6wl7ascdy-s2n-tls-1.0.0
        ╚═══nix-support/propagated-build-inputs: …/nix/store/8iyzxj2ysxnknxc7jrldcsk2zzhv7ff1-openssl-1.1.1k-dev …
            => /nix/store/8iyzxj2ysxnknxc7jrldcsk2zzhv7ff1-openssl-1.1.1k-dev
            ╚═══nix-support/propagated-build-inputs: … /nix/store/w99zrfcvxvh0y46sx8p6lbdjla4wdxnj-openssl-1.1.1k-bin /nix/store/5…
                => /nix/store/w99zrfcvxvh0y46sx8p6lbdjla4wdxnj-openssl-1.1.1k-bin
```
