From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Thu, 31 Dec 2020 16:45:58 +0000
Message-ID: <95536.c753003425@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-753003425
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this very useful to cache developer environments.

We use `mkShell` to make the environments with python Packages in as well as other programs on `PATH`. We also have the need to ensure on CI that they work, and to add GC roots to those environments so that they don't get accidentally GCd.

I am using now:

```nix
{
  python-env = pkgs.mkShell {
    buildInputs = [
      (python.withPackages (ps: with ps; [
        numpy
        scipy
        # ... other stuff
      ]))
      exiftool
    ];
  };
  python-env-noenv = python-env.inputDerivation;
}
```

This allows me to

```sh
nix-shell -A python-env
```

to enter the shell, and

```sh
nix-build -A python-env-noenv --out-link my-gc-root
```

to do the CI and the GC root.
