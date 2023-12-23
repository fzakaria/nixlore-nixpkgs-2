From: "toothbrush" <toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: add fapiSupport parameter
Date: Sat, 23 Dec 2023 02:44:58 +0000
Message-ID: <240803.c1868180258@nixpkgs.nixlore.dev>
In-Reply-To: <240803@nixpkgs.nixlore.dev>
References: <240803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240803#issuecomment-1868180258
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this looks promising to me because i'm also trying to squash the FAPI backend error-spam when using TPM2 and SSH.

I'm quite confused that this PR supposedly has no conflicts with the `master` branch though, because as far as i can tell right now this is on `master`:

https://github.com/NixOS/nixpkgs/blob/ee63fd6a4985e668a523e1270487de4e7b7af9e1/pkgs/misc/tpm2-pkcs11/default.nix#L32-L35

Does that mean that the patches from this PR have already been cherry-picked into `master`?

Anyway i also wanted to point out that this did not work for me -- i had to use the `--with-fapi=no` flag instead.  The nixpkgs `tpm2-pkcs11` refers to version 1.9.0 of https://github.com/tpm2-software/tpm2-pkcs11/tree/1.9.0, which as far as i can tell has already seen the flag renamed:

https://github.com/tpm2-software/tpm2-pkcs11/blob/dd0cd0eaad57d8a96b7617cc700c69645b4c5bca/configure.ac#L117-L122

Anyway, this isn't blocking me, but in case someone comes looking for a resolution of the error-spam issue, here's what i did in the meantime to fix it:

```nix
  security.tpm2.pkcs11.package = pkgs.tpm2-pkcs11.overrideAttrs (oldAttrs: rec {
    configureFlags = [
      "--with-fapi=no"
    ];
  });
```
