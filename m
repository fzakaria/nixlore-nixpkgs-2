From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Erlang package set improvements
Date: Wed, 25 Aug 2021 14:25:51 +0000
Message-ID: <135450.c905548557@nixpkgs.nixlore.dev>
In-Reply-To: <135450@nixpkgs.nixlore.dev>
References: <135450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135450#issuecomment-905548557
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Somehow after this `erlang_nox` depends on `gtk2`.

```
- /nix/store/26rd52m0gnkgja6cqsxizc6j16mp24cf-erlang-24.0.5.drv:{out}
+ /nix/store/4myv4ih8fqbs8srp4fmx7z7jrv1d06dq-erlang-24.0.5.drv:{out}
• The set of input derivation names do not match:
    + glu-9.0.2
    + libGL-1.3.3
    + libX11-1.7.2
    + wxwidgets-3.0.5
• The environments do not match:
    buildInputs=''
    - /nix/store/4r91yracb8njrdhixwpap5igiab6gw5n-ncurses-6.2-dev /nix/store/spplxj25p8qmvvi94fm9k6r33586567w-openssl-1.1.1k-dev /nix/store/vgid2xlhpcpk4qbll9bsxz821ncqpgyi-systemd-247.6-dev+ /nix/store/4r91yracb8njrdhixwpap5igiab6gw5n-ncurses-6.2-dev /nix/store/spplxj25p8qmvvi94fm9k6r33586567w-openssl-1.1.1k-dev /nix/store/qhy3i31xw1ydgy23ymbv69ap3l1yxghx-libGL-1.3.3-dev /nix/store/p90c9rv3q1hzx80314c1wxs5rfi9k7n1-glu-9.0.2-dev /nix/store/8vy3p1bd0hr0hzgpzq7w9fm37hy3pjk1-wxwidgets-3.0.5 /nix/store/zbibvxjirly4gcykl6l4d08arajz8mk6-libX11-1.7.2-dev /nix/store/vgid2xlhpcpk4qbll9bsxz821ncqpgyi-systemd-247.6-dev
''
    configureFlags=''
    - --with-ssl=/nix/store/8s6y3c1i5pyf7i85jb68k7ph4m4z6r3h-openssl-1.1.1k --with-ssl-incl=/nix/store/spplxj25p8qmvvi94fm9k6r33586567w-openssl-1.1.1k-dev --enable-threads --enable-smp-support --enable-kernel-poll --enable-hipe --enable-systemd+ --with-ssl=/nix/store/8s6y3c1i5pyf7i85jb68k7ph4m4z6r3h-openssl-1.1.1k --with-ssl-incl=/nix/store/spplxj25p8qmvvi94fm9k6r33586567w-openssl-1.1.1k-dev --enable-threads --enable-smp-support --enable-kernel-poll --enable-hipe --enable-wx --enable-systemd
''
```
