From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sat, 13 Jan 2024 20:41:12 +0000
Message-ID: <234367.rc1451603224@nixpkgs.nixlore.dev>
In-Reply-To: <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1451603224
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,18 +28,63 @@ let
> [...]
> +    infoDirAddenda = stdenv.mkDerivation {
> +      inherit (stdenv) system;
> +      name = "${name}-info-dir-addenda";
> +      passAsFile = ["buildCommand"];
> +      buildCommand = ''
> +        shopt -s nullglob
> +        mkdir -p $out/share/info
> +        for path in ${builtins.concatStringsSep " " infoPaths}; do

```suggestion
        for path in ${lib.escapeShellArgs infoPaths}; do
```
