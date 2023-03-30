From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 30 Mar 2023 23:26:12 +0000
Message-ID: <207115.c1491091210@nixpkgs.nixlore.dev>
In-Reply-To: <207115@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#issuecomment-1491091210
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to eval in `staging` as:
```
$ nix-env -qa --json --arg config 'import <nixpkgs/pkgs/top-level/packages-config.nix>' --option build-users-group  '""' -I nixpkgs=. -f .
error:
       … while calling the 'abort' builtin

         at /home/slyfox/dev/git/nixpkgs-staging/lib/customisation.nix:179:65:

          178|
          179|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |                                                                 ^
          180|

       error: evaluation aborted with the following error message: 'Function called without required argument "pkgconfig" at /home/slyfox/dev/git/nixpkgs-staging/pkgs/os-specific/linux/freeipa/default.nix:4, did you mean "pkg-config" or "pkgconf"?'
```
Looks related?
