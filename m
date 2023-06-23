From: "samchan0221" <samchan0221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Program linked to the wrong libc.so.6 after updated nixpkgs flake input to 23.05 (version `GLIBC_ABI_DT_RELR' not found)
Date: Fri, 23 Jun 2023 13:10:48 +0000
Message-ID: <239111.c1604264754@nixpkgs.nixlore.dev>
In-Reply-To: <239111@nixpkgs.nixlore.dev>
References: <239111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239111#issuecomment-1604264754
X-GitHub-Login: samchan0221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you able to reproduce this using a build that occurs inside a derivation? Ideally one for which you can post a `nix` expression that reproduces the issue.
> 
> Your issue shows you running `cargo` from the command line -- which, frankly, is a strategy laden with landmines. `cargo` will happily look all over the filesystem for `libc`s to link with; nothing is constraining its view of what are/aren't acceptable paths.

You're right, when I build and run it as a derivation like this, it doesn't reproduce the error. I'm still too naive on nix. Thank you!
```nix
naersk'.buildPackage ({
  name = "demo";
  src = ./demo;
  buildInputs = [
    openssl
    pkg-config
  ];
});
```
