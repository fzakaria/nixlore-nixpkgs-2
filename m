From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cask: Fix shebang of cask executable
Date: Sun, 23 May 2021 16:44:43 +0000
Message-ID: <123134.rc637572557@nixpkgs.nixlore.dev>
In-Reply-To: <123134.patch.29c2135a2784@nixpkgs.nixlore.dev>
References: <123134@nixpkgs.nixlore.dev> <123134.patch.29c2135a2784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123134#discussion_r637572557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cask/default.nix b/pkgs/development/tools/cask/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ''
>      emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
> +    patchShebangs bin/cask

```suggestion
    patchShebangs --host bin/cask
```
