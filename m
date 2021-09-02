From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: use toPythonApplication
Date: Thu, 02 Sep 2021 18:43:42 +0000
Message-ID: <136456.c911958691@nixpkgs.nixlore.dev>
In-Reply-To: <136456@nixpkgs.nixlore.dev>
References: <136456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136456#issuecomment-911958691
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's definitely an annoying issue. But this is not the way to fix it. The core issue you experience is that the interpreter is propagated, but that's done for convenience and sort of a necessity when building a package. The real issue is how `nix-shell` is not designed for this use case.

I don't know your way of working. I take it you do something like
```nix
mkShell {
  nativeBuildInputs = [
    gixy 
    python36
  ];
}
```

What happens is that you essentially get the build environment for the shell, and that includes the propagated Python because `nix-shell` runs build hooks. What you actually want, is just the packages themselves. If you use the new `nix` command you get that with `nix shell`. Using the old `nix-shell`, you need to set `PATH` somehow, e.g. using

```nix
with import (fetchTarball "channel:nixos-unstable") {};

let
  packages = [
    gixy
    python36
  ];

in mkShell {
  shellHook = ''
    export PATH=${lib.makeBinPath packages}:$PATH
  '';
}
```
Now the hooks are not ran for the list of packages. Note I am not using here the `packages` parameter to `mkShell` because that's just an alias for `*Inputs` and doesn't solve the issue.
