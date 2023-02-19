From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Sun, 19 Feb 2023 22:45:37 +0000
Message-ID: <217232.rc1111336484@nixpkgs.nixlore.dev>
In-Reply-To: <217232.patch.838ec97df739@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev> <217232.patch.838ec97df739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#discussion_r1111336484
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/default.nix
> @@ -0,0 +1,7 @@
> +{ replaceWorkspaceValues, runCommand }:

instead of testing the behavior of `replaceWorskpaceValues`, what if we just test `cargoLock.lockFile` directly?

```toml
[dependencies.rustpython-compiler-core]
package = "rustpython-compiler-core"
git = "https://github.com/RustPython/RustPython"
```
