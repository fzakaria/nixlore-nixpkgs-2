From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaxg: Removed unstable from name
Date: Wed, 24 Jun 2020 16:03:38 +0000
Message-ID: <91406.c648912498@nixpkgs.nixlore.dev>
In-Reply-To: <91406@nixpkgs.nixlore.dev>
References: <91406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91406#issuecomment-648912498
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure that is already the case

no it's not, nix-build's syntax is not consistent with nix-env:
```
$ nix-env -i yaxg
error: selector 'yaxg' matches no derivations
```

working commands:
```
$ nix-env -i yaxg-unstable
$ nix-env -iA nixpkgs.yaxg
```
nix-env -i doesn't read the pname and search against it, instead it takes the full name and strips the version with something like `/-[0-9-]*$/d`. 

`nix-env -i yaxg` is shorter than either of these, and doesn't give the feeling of installing unstable software. needing to append -unstable makes me as a user feel like I'm installing a beta version, like `firefox-beta` or `something-git`. To me, the existence of the postfix -unstable implies that the software has an alternative stable version, is undergoing rapid changes, or is very new. None of these are true for yaxg anymore.

Anyways, I just remembered it's actually in the nixpkgs manual that you should add -unstable to the name of "non releases". It also says the version should always start with a number. So technically -unstable should be moved from the version to the name.
https://nixos.org/nixpkgs/manual/#sec-package-naming

Considering yaxg really is stable, maybe I'll bug upstream to tag this as 1.0 or something.
