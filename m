From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 06 Apr 2023 15:36:06 +0000
Message-ID: <177578.c1499262836@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1499262836
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Rotaerk , thanks for all the work you put in this PR so far. I have been long observing this thread. Today I wanted to checkout your current progress and built a small flake and encountered a build error which i just wanted to feedback here.

```bash
error: builder for '/nix/store/6hlx0kgx91bvp8ss6qpqvlspf125r3kq-godot-mono-glue-3.5.1.drv' failed with exit code 2;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/712nc5l06rfd7ci36sxh5ml8kv8fz8bd-source
       > source root is source
       > patching sources
       > applying patch /nix/store/wzhb6zkgl2vv5rqkjqjhm5a41c8sv7im-detect.py.patch
       > patching file platform/x11/detect.py
       > applying patch /nix/store/ld9ijahcrfwdnf63dmj6gr41f7fz2074-dont_clobber_environment.patch
       > patching file SConstruct
       > patch: **** malformed patch at line 24: +#
       >
       For full logs, run 'nix log /nix/store/6hlx0kgx91bvp8ss6qpqvlspf125r3kq-godot-mono-glue-3.5.1.drv'.
error: 1 dependencies of derivation '/nix/store/3x2ymawjl4p88wh42bh5f3pi8d03839q-godot-mono-3.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ay844ms0a75prlfvrsqiyvld4gfhcdgj-nix-shell-env.drv' failed to build
```

And here my flake file to reproduce:

```nix
{
  inputs = {
    nixpkgs.url = "github:Rotaerk/nixpkgs/3ceed29c44841fc796869a67e7a6d4cead464a07";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = [pkgs.godot-mono];
    };
  };
}

```
