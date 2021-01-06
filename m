From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add currently compiling package dirs to load-path
Date: Wed, 06 Jan 2021 20:58:29 +0000
Message-ID: <107777.c755685719@nixpkgs.nixlore.dev>
In-Reply-To: <107777@nixpkgs.nixlore.dev>
References: <107777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107777#issuecomment-755685719
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "emacsHookDone=1" part is admittedly very hacky, suggestions are appreciated.

You could split `addToEmacsLoadPath`, `addToEmacsNativeLoadPath`, and `addEmacsVars` into a separate file (e.g. `emacs-funcs.sh`) and source it from both `setupHook` and `postInstall`.

```nix
{
  setupHook = ''
    source ${./emacs-funcs.sh}

    if [[ ! -v emacsHookDone ]]; then
      emacsHookDone=1

      # If this is for a wrapper derivation, emacs and the dependencies are all
      # run-time dependencies. If this is for precompiling packages into bytecode,
      # emacs is a compile-time dependency of the package.
      addEnvHooks "$hostOffset" addEmacsVars
      addEnvHooks "$targetOffset" addEmacsVars
    fi
  '';

  postInstall = ''
    # Make sure the current package's elisp files are in load-path, otherwise
    # (require 'file-b) from file-a.el in the same package will fail.
    source ${./emacs-funcs.sh}
    addEmacsVars "$out"

    # ...
  '';
}
```

So basically rename `setup-hook.sh` so maintainers don't get confused and move the hook install into `setupHook` in the derivation.
