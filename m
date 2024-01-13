From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sat, 13 Jan 2024 20:51:08 +0000
Message-ID: <234367.rc1451604545@nixpkgs.nixlore.dev>
In-Reply-To: <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1451604545
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,18 +28,63 @@ let
> [...]
> +      passAsFile = ["buildCommand"];
> +      buildCommand = ''
> +        shopt -s nullglob
> +        mkdir -p $out/share/info
> +        for path in ${builtins.concatStringsSep " " infoPaths}; do
> +          [[ -s $path/dir ]] && continue || :
> +          for file in $path/*.info{,.gz}; do
> +            ${buildPackages.texinfo}/bin/install-info $file $out/share/info/dir

```suggestion
            ${buildPackages.texinfo}/bin/install-info "$file" $out/share/info/dir
```
