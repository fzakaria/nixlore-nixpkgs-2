From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Wed, 16 Feb 2022 04:20:23 +0000
Message-ID: <160102.c1041089338@nixpkgs.nixlore.dev>
In-Reply-To: <160102@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#issuecomment-1041089338
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just use `libkrb5` on darwin?

There seems to be an evaluation problem shown in the OfBorg aarch64-darwin test caused by 

```Nix
  krb5 = callPackage ../development/libraries/kerberos/krb5.nix {
    inherit (buildPackages.darwin) bootstrap_cmds;
  };
```

in `all-packages.nix`

Not sure if things work on x86_64-darwin.
