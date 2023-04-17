From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:36:38 +0000
Message-ID: <226218.rc1168622713@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168622713
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -62,20 +139,15 @@ stdenv.mkDerivation rec {
> [...]
> +    "--with-imagelib=${imagelibChoice}"
> +    "--with-type-engines=${lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) typeEnginesChoices))}"
> +    "--with-tools=${lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) toolsChoices))}"
> +    "--with-gui=${lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) guiChoices))}"
> +  ] ++ lib.optionals (gtk != null) [
> +    "--with-gtk=${lib.versions.major gtk.version}.0"
> +  ] ++ [
> +    (lib.withFeature withX11 "x")

Nit

```suggestion
    "--with-gui=${lib.concatStringsSep "," (builtins.attrNames (lib.filterAttrs (n: v: v) guiChoices))}"
    (lib.withFeature withX11 "x")
  ] ++ lib.optionals (gtk != null) [
    "--with-gtk=${lib.versions.major gtk.version}.0"
```
