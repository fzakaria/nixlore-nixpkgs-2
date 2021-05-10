From: "tapayne88" <tapayne88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.8.0 -> 1.9.1
Date: Mon, 10 May 2021 13:25:55 +0000
Message-ID: <121828.c836697026@nixpkgs.nixlore.dev>
In-Reply-To: <121828@nixpkgs.nixlore.dev>
References: <121828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121828#issuecomment-836697026
X-GitHub-Login: tapayne88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm unable to install 1password since this update. I get the following
```
building '/nix/store/j3aawc5w56vlvy1g1lh8a144gb54jpnw-1password-1.9.1.drv'...
unpacking sources
gzip: Payload.gz: No such file or directory
cpio: premature end of archive
builder for '/nix/store/j3aawc5w56vlvy1g1lh8a144gb54jpnw-1password-1.9.1.drv' failed with exit code 2
```
`nix-shell -p nix-info --run "nix-info -m"`
```
  /nix/store/409niiibklx2x14b1jaklc81p4k4z46l-readline-7.0p5
  /nix/store/ax66zc5bysak154321icmrslgh45xi4k-nix-info
  /nix/store/cqriycvp0h2cpkd2wjhyws2002v3gxw4-bash-interactive-4.4-p23-dev
  /nix/store/kd7azfw8riv2rbamjplpq7cbv98g2339-bash-interactive-4.4-p23-doc
  /nix/store/l21b7fhynsfnkv92gd3g7wb5prn0vys5-bash-interactive-4.4-p23-info
  /nix/store/lmkym1rhddadra9rszbd5s9zvimw60ca-bash-interactive-4.4-p23-man
  /nix/store/xrcd79823r40r6633pral3n3wcnrkdwd-bash-interactive-4.4-p23
copying path '/nix/store/kd7azfw8riv2rbamjplpq7cbv98g2339-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/l21b7fhynsfnkv92gd3g7wb5prn0vys5-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/lmkym1rhddadra9rszbd5s9zvimw60ca-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/ax66zc5bysak154321icmrslgh45xi4k-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/409niiibklx2x14b1jaklc81p4k4z46l-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/xrcd79823r40r6633pral3n3wcnrkdwd-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/cqriycvp0h2cpkd2wjhyws2002v3gxw4-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(thomas.payne): `"home-manager-20.09, nixpkgs-20.09pre246824.1b688ca59ba, nixpkgs-unstable-21.05pre287374.1c16013bd6e"`
 - nixpkgs: `/Users/thomas.payne/.nix-defexpr/channels/nixpkgs`
```
I've done a bit of digging and running this line produces a different folder structure in `1.9.1` to `1.8.0`
https://github.com/NixOS/nixpkgs/blob/acd5e6707e93c6b0928c96bc43057e91fa0bcee0/pkgs/applications/misc/1password/default.nix#L27

- `1.8.0`
```console
❯ op_1.8.0 xar -xf ~/Downloads/op_darwin_amd64_v1.8.0.pkg                                                                                                                                                                                  
❯ op_1.8.0 tree                                                                                                                                                                                                                            
.
├── Bom
├── PackageInfo
├── Payload
└── Scripts

0 directories, 4 files
```
- `1.9.1`
```console
❯ op_1.9.1 xar -xf ~/Downloads/op_darwin_amd64_v1.9.1.pkg                                                                                                                                                                                   
❯ op_1.9.1 tree                                                                                                                                                                                                                            
.
├── Distribution
└── op.pkg
    ├── Bom
    ├── PackageInfo
    ├── Payload
    └── Scripts

1 directory, 5 files
```
