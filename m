From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `reanimate-svg` Haskell package is broken due to failing tests
Date: Mon, 12 Feb 2024 15:58:27 +0000
Message-ID: <153078.c1938979828@nixpkgs.nixlore.dev>
In-Reply-To: <153078@nixpkgs.nixlore.dev>
References: <153078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153078#issuecomment-1938979828
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm almost certain that the error `rsvg-convert: startProcess: posix_spawnp: illegal operation (Inappropriate ioctl for device)` is caused by the executable `rsvg-convert` not being available on the PATH.

Here's a GHCi session on macOS trying to execute a non-existing executable using the `typed-process` library (which `reanimate-svg` uses):

```log
$ cabal repl -b typed-process
ghci> import System.Process.Typed
ghci> startProcess $ proc "non-existing-exe" []
*** Exception: non-existing-exe: startProcess: posix_spawnp: failed (Undefined error: 0)
```

and here's the error on Linux:

```log
$ cabal repl -b typed-process
ghci> import System.Process.Typed
ghci> startProcess $ proc "non-existing-exe" []
*** Exception: non-existing-exe: startProcess: posix_spawnp: does not exist (No such file or directory)
```

So I think this can be fixed by adding [librsvg](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=rsvg-convert) as a runtime dependency and adjusting the PATH accordingly.
