From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 19:10:16 +0000
Message-ID: <212460.c1402455646@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402455646
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to already build fine? Have you tested on the latest nixos-unstable?
```
(with the PR)
[nix-shell:~/.cache/nixpkgs-review/pr-212460]$ nix-build -E 'with import ./nixpkgs {}; (nixos { environment.noXlibs = t
/nix/store/cqlxav1yhac52qi1zl7fa9rdfqv66v8a-murmur-1.4.287
(without; latest nixos-unstable)
[nix-shell:~/.cache/nixpkgs-review/pr-212460]$ nix-build -E 'with import /home/ckie/git/nixpkgs {}; (nixos { environment.noXlibs = true; boot.isContainer = true; system.build.a = pkgs.murmur;}).a'
/nix/store/cqlxav1yhac52qi1zl7fa9rdfqv66v8a-murmur-1.4.287

(double-check)
[nix-shell:~/.cache/nixpkgs-review/pr-212460]$ nix-instantiate --eval --json -E 'with import /home/ckie/git/nixpkgs {}; (nixos { environment.noXlibs = true; boot.isContainer = true; system.build.a = pkgs.murmur;}).config.fonts.fontconfig.enable'
false
 
[nix-shell:~/.cache/nixpkgs-review/pr-212460]$ nix-instantiate --eval --json -E 'with import /home/ckie/git/nixpkgs {}; (nixos { boot.isContainer = true; system.build.a = pkgs.murmur;}).config.fonts.fontconfig.enable'
true

```
