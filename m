From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubioath-flutter: 6.1.0 -> 6.2.0
Date: Thu, 10 Aug 2023 12:22:13 +0000
Message-ID: <230674.c1673116423@nixpkgs.nixlore.dev>
In-Reply-To: <230674@nixpkgs.nixlore.dev>
References: <230674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230674#issuecomment-1673116423
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems yubioath-flutter still does not build as of today. Would anyone be able to report on the status of this PR? How far is it from being merged? Thanks.

It should still build, and is indeed successfully being built by Hydra. Can you please explain where you're seeing build failures and what system type you're on?

```
[lukegb@totoro:~/Projects/nixpkgs/check-yubioath-builds]$ git rev-parse HEAD
b8392f9eb12070b647d711c3964ebc89c5d34854

[lukegb@totoro:~/Projects/nixpkgs/check-yubioath-builds]$ nix-build -A yubioath-flutter
/nix/store/q162ijbka1rbkxkh9ljvzfhnmwc1mpdv-yubioath-flutter-6.1.0

[lukegb@totoro:~/Projects/nixpkgs/check-yubioath-builds]$ $(nix-build -A nix-info)/bin/nix-info -m
these paths will be fetched (0.28 MiB download, 1.33 MiB unpacked):
  /nix/store/94x80fp2gyj14l6w4b8yn7kkgshifh2a-nix-info
  /nix/store/jids6qqs36p4ds9ghpkcw57kbhp8lbq2-findutils-4.9.0
copying path '/nix/store/jids6qqs36p4ds9ghpkcw57kbhp8lbq2-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/94x80fp2gyj14l6w4b8yn7kkgshifh2a-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.61, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-22.05pre375061.c777cdf5c56"`
 - channels(lukegb): `""`
 - nixpkgs: `/home/lukegb/depot/third_party/nixpkgs`
```
