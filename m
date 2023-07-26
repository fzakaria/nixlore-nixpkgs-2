From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Wed, 26 Jul 2023 17:29:50 +0000
Message-ID: <148947.rc1275282963@nixpkgs.nixlore.dev>
In-Reply-To: <148947.patch.a9a032fa74a9@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev> <148947.patch.a9a032fa74a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#discussion_r1275282963
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -180,9 +180,10 @@ buildPythonApplication rec {
>      '';
>  
>    installPhase = ''
> +    set -o nounset

```
/nix/store/zx2jzw5j0lxigaq34wmyfkcia3n0cvxi-install-shell-files/nix-support/setup-hook: line 100: $1: unbound variable
```

I don't think this is worth setting like this because if someone changes one of the hooks but doesn't build kitty then the breakage will go undiscovered. Until the channels are updates (like what seems to have happened here)

a better place to start adding these would be `pkgs/test/`

example
```diff
diff --git a/pkgs/test/install-shell-files/default.nix b/pkgs/test/install-shell-files/default.nix
index aef5acc1de6b..27363175cfc3 100644
--- a/pkgs/test/install-shell-files/default.nix
+++ b/pkgs/test/install-shell-files/default.nix
@@ -5,7 +5,7 @@ let
     runCommandLocal "install-shell-files--${name}" ({
       nativeBuildInputs = [ installShellFiles ];
       meta.platforms = lib.platforms.all;
-    } // env) buildCommand;
+    } // env) ("set -o nounset\n" + buildCommand);
 in
 
 recurseIntoAttrs {
```

```diff
$ nix build ".#tests.install-shell-files.install-completion"
this derivation will be built:
  /nix/store/bblpr8v64b153v0p842hv7fp2dvppy59-install-shell-files--install-completion.drv
building '/nix/store/bblpr8v64b153v0p842hv7fp2dvppy59-install-shell-files--install-completion.drv'...
install-shell-files> /nix/store/zx2jzw5j0lxigaq34wmyfkcia3n0cvxi-install-shell-files/nix-support/setup-hook: line 100: $1: unbound variable
```
