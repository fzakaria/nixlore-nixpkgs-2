From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeHardcodeGsettingsPatch: Support other constructors
Date: Thu, 15 Dec 2022 20:08:12 +0000
Message-ID: <206291.c1353647195@nixpkgs.nixlore.dev>
In-Reply-To: <206291@nixpkgs.nixlore.dev>
References: <206291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206291#issuecomment-1353647195
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, the tests do not want to eval for some reason:

```ShellSession
$ nix-build -A makeHardcodeGsettingsPatch.tests
error: cannot evaluate a function that has an argument without a value ('src')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/expressions/language-constructs.html#functions.

       at /home/jtojnar/Projects/nixpkgs/pkgs/build-support/make-hardcode-gsettings-patch/default.nix:41:7:

           40|     {
           41|       src,
             |       ^
           42|       schemaIdToVariableMapping,
```

And while I am able to build it in `nix repl`:

```nix
nix-repl> :b makeHardcodeGsettingsPatch {
            src = ./pkgs/build-support/make-hardcode-gsettings-patch/test;
            schemaIdToVariableMapping = {
              "org.gnome.evolution-data-server.addressbook" = "EDS";
              "org.gnome.evolution.calendar" = "EVO";
            };
          }

This derivation produced the following outputs:
  out -> /nix/store/f3xci4y7bl3mm68bsv9w4ry9q87sa5sr-hardcode-gsettings.patch
```

But the produced output is an empty file.

**Edit:** Turns out `nix-build` was just running the `__functor` attribute.
