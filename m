From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Sat, 12 Nov 2022 19:07:12 +0000
Message-ID: <200864.c1312552516@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1312552516
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this, I just pulled latest master (df5acd726b633c6490b3af5fe3118ed77e42ce03), and then I ran:
```
$ nix-build -A php80 -A php81
```

I get two working PHP builds out of it. Also `php81.extensions.fileinfo` is an upstream PHP extension and none of them ever depend on the versions of third party extensions (which was the ones updated in the PR you mentioned: #200839). So I would say it's close to impossible that that PR caused this issue.

I'm not sure if it's something with nix 2.11 that causes this, or if you have some unstable features enabled or so like flakes.

I'm using stable nix:
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 22.11 (Raccoon), 22.11.git.872fceeed60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/etc/nixos/nix/nixos-unstable`
```
