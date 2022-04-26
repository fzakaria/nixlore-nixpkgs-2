From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Tue, 26 Apr 2022 10:40:49 +0000
Message-ID: <164879.c1109637867@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1109637867
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `install_name_tool` on a symlink with the `codesign` wrapper is making things confusing. The `preCheck` rewriting is hitting the `invproj -> proj` symlink and rewriting the contents of `proj`, and then the wrapper is replacing `invproj` with a correctly signed copy. This breaks the symlink and leaves `proj` with a broken signature.

But that's a bit of an aside. IIUC the `preCheck` phase is rewriting the binaries to refer to the temporary build dir. It's easier and cleaner to configure the dynamic linker to have temporary additional search paths. This following works for me on aarch64-darwin (didn't test anything else).

```nix
{
  # ...
  preCheck =
    let
      libPathEnvVar = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
    in
      ''
        export HOME=$TMPDIR
        export TMP=$TMPDIR
        export ${libPathEnvVar}=$PWD/lib
      '';
}
```
