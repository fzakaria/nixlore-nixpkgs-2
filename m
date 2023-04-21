From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: boinc
Date: Fri, 21 Apr 2023 18:43:19 +0000
Message-ID: <227462.c1518210659@nixpkgs.nixlore.dev>
In-Reply-To: <227462@nixpkgs.nixlore.dev>
References: <227462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227462#issuecomment-1518210659
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Testing https://github.com/NixOS/nixpkgs/pull/227479, I get this error:

```
➜  nixos nixos-rebuild build -I nixpkgs=https://github.com/Atemu/nixpkgs/archive/1c00b9d6d2a8b157235dfcc0d09501705bf894f6.tar.gz
building Nix...
building the system configuration...
error: attribute 'isx86' missing

       at /nix/store/p9r2xrn3jh65aaxvdzxqbq2wgrgyl6mn-source/pkgs/top-level/all-packages.nix:374:20:

          373|
          374|   buildFHSEnv = if stdenv.isx86 then buildFHSEnvBubblewrap else buildFHSEnvChroot;
             |                    ^
          375|   buildFHSEnvChroot = callPackage ../build-support/build-fhsenv-chroot { }; # Deprecated; use buildFHSEnv/buildFHSEnvBubblewrap
       Did you mean isi686?
(use '--show-trace' to show detailed location information)

```

Trace: [with-trace.txt](https://github.com/NixOS/nixpkgs/files/11298620/with-trace.txt)
