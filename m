From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Fri, 10 Dec 2021 00:17:13 +0000
Message-ID: <148947.c990434545@nixpkgs.nixlore.dev>
In-Reply-To: <148947@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#issuecomment-990434545
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be better as a hook https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks
> 
> Some examples https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/install-shell-files/default.nix
> 
> https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/setup-hooks
> 
> https://github.com/NixOS/nixpkgs/search?q=makeSetupHook&type=

I don't really understand that documentation. I'm only up to part 33 of [How to Learn Nix](https://ianthehenry.com/posts/how-to-learn-nix), and sentences like "Packages adding a hook should not hard code a specific hook, but rather choose a variable relative to how they are included." are still just gobbledygook to me.

Based on the example code I'm *guessing* I need something like this (thrown together):

`pkgs/build-support/setup-hooks/shell-check.bash`:

```
shellCheck() {
    shellcheck -- "$@"
}
```

`pkgs/build-support/shell-check/default.nix`:

```
{ makeSetupHook, tests }:

let
  setupHook = makeSetupHook { name = "shell-check"; } ../setup-hooks/shell-check.sh;
in

setupHook.overrideAttrs (oldAttrs: {
  passthru = (oldAttrs.passthru or {}) // {
    tests = tests.shell-check;
  };
})
```

and then I need to use `shellCheck "$out/bin/foo"` in `checkPhase`? Is that better than just `shellcheck "$out/bin/foo"` in `checkPhase`? Or, more likely, am I missing something important?
