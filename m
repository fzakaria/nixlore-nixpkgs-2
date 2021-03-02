From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Tue, 02 Mar 2021 03:40:40 +0000
Message-ID: <112276.c788555921@nixpkgs.nixlore.dev>
In-Reply-To: <112276@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#issuecomment-788555921
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks cross-compiled `python3.buildEnv`/`python3.withPackages` with an eval failure:
```
error: --- EvalError --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
at: (520:79) in file: /home/ben/Documents/Projects/nixpkgs/pkgs/top-level/all-packages.nix

   519| 
   520|   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
      |                                                                               ^
   521|                               ../build-support/setup-hooks/make-wrapper.sh;

attribute 'runtimeShell' missing
```
