From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter macos: AttributeError: dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found
Date: Wed, 08 Dec 2021 10:00:22 +0000
Message-ID: <136485.c988666141@nixpkgs.nixlore.dev>
In-Reply-To: <136485@nixpkgs.nixlore.dev>
References: <136485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136485#issuecomment-988666141
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TDLR; there is a quick-fix if you just want to get jupyter running.  Just do

    export DYLD_LIBRARY_PATH=/System/Library/Frameworks/Foundation.framework/Versions/C/Resources/BridgeSupport

## Recap

I still have this problem on darwin after a recent `nixpkgs-unstable`.

`jupyter notebook` fails because it imports `send2trash`, so the failure can quickly be verified with

    nix-shell --pure -p 'python39Packages.send2trash' --command 'python -m send2trash'

This prints out a trace that ends with

    AttributeError: dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found

The fundamental problem is that [ctypes.util.find_library('Foundation') returns `None`, so LoadLibrary(find_library(...)) doesn't load anything](https://github.com/arsenetar/send2trash/blob/1.5.0/send2trash/plat_osx.py#L14).

    nix-shell --pure -p python39Packages.python --command "python -c \"import ctypes.util; print(ctypes.util.find_library('Foundation'))\""

prints `None`.

By setting `DYLD_LIBRARY_PATH`, `find_library` will return the path, and the rest will work.

As a temporary fix, I set it in a `shellHook` in my `shell.nix` file with
```
with import <nixpkgs> {};
mkShell {
  buildInputs = [
    python39Packages.jupyter
 ];
  shellHook = ''
    export DYLD_LIBRARY_PATH=/System/Library/Frameworks/Foundation.framework/Versions/C/Resources/BridgeSupport
  '';
}
```
While this doesn't solve the problem longterm I hope this is useful for the people who come here in search of a quick solution.
