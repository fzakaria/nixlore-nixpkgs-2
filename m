From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: add bash completion
Date: Tue, 11 Aug 2020 05:50:37 +0000
Message-ID: <95106.rc468341021@nixpkgs.nixlore.dev>
In-Reply-To: <95106.patch.738d3dda54b3@nixpkgs.nixlore.dev>
References: <95106@nixpkgs.nixlore.dev> <95106.patch.738d3dda54b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95106#discussion_r468341021
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tanka/default.nix b/pkgs/applications/networking/cluster/tanka/default.nix
> @@ -15,6 +15,13 @@ buildGoModule rec {
>  
>    buildFlagsArray = [ "-ldflags=-s -w -X main.Version=${version}" ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    echo "complete -C $out/bin/tk tk" > $TMP/tk.bash
> +    installShellCompletion $TMP/tk.bash

If anything `$TMPDIR`. But the derivation is already built in a temporary directory, so I'd rather use:

```suggestion
    echo "complete -C $out/bin/tk tk" > tk.bash
    installShellCompletion tk.bash
```
