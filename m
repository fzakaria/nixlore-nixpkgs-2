From: "DasenB" <DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Passbolt
Date: Wed, 13 Nov 2024 09:07:47 +0000
Message-ID: <227484.c2472910008@nixpkgs.nixlore.dev>
In-Reply-To: <227484@nixpkgs.nixlore.dev>
References: <227484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227484#issuecomment-2472910008
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro
Could you explain a bit what problems occur during building?
I tried to build your package using `nix-build -E 'with import <nixpkgs> {}; callPackage ./passbolt.nix {}'` and it worked.
It produced some warnings along the way but the the build finished and created a result directory with a bunch of binaries and php files.
```
WARNING: composer files validation failed

The validation of the composer.json and composer.lock failed.
Make sure that the file composer.lock is consistent with composer.json.

This often indicates an issue with the upstream project, which can typically be resolved by reporting the issue to the relevant project maintainers.

To address the issue efficiently, follow one of these steps:
  1. File an issue in the project's issue tracker with detailed information (run 'composer update --lock --no-install' to fix the issue), and apply any available remote patches as a temporary solution with (with fetchpatch).
  2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.

This check is not blocking, but it is recommended to fix the issue.
```
The comment in your package.nix indicates that this is the problem. I do not know much about php and composer but maybe we can just ignore that as a project specific oddity?
