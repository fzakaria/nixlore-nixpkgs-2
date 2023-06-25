From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Sun, 25 Jun 2023 22:29:31 +0000
Message-ID: <223575.r1497210756@nixpkgs.nixlore.dev>
In-Reply-To: <223575@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#pullrequestreview-1497210756
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build failes because the hash has changed upstream:
```
nix-build -A libsearpc        
these 2 derivations will be built:
  /nix/store/nj5k9sq1h3ih558zqx822xbk0a0cxcbf-source.drv
  /nix/store/nk77fdwy25f3krp0g5zvfd0zy57j5maq-libsearpc-3.3.drv
building '/nix/store/nj5k9sq1h3ih558zqx822xbk0a0cxcbf-source.drv'...

trying https://github.com/haiwen/libsearpc/archive/v3.3-latest.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 54373    0 54373    0     0  69759      0 --:--:-- --:--:-- --:--:--  205k
unpacking source archive /build/v3.3-latest.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/nj5k9sq1h3ih558zqx822xbk0a0cxcbf-source.drv':
         specified: sha256-FfPgPERmdGaOAWz5y0PO//rPhMhdkTkWgmQa45ytRPA=
            got:    sha256-nYYp3EyA8nufhbWaw4Lv/c4utGYaxC+PoFyamUEVJx4=
error: 1 dependencies of derivation '/nix/store/nk77fdwy25f3krp0g5zvfd0zy57j5maq-libsearpc-3.3.drv' failed to build
```
can you update it?
