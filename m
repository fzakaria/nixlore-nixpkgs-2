From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdvi: init at 0.14
Date: Mon, 14 Aug 2023 19:19:35 +0000
Message-ID: <236518.rc1293876852@nixpkgs.nixlore.dev>
In-Reply-To: <236518.rc1225921605@nixpkgs.nixlore.dev>
References: <236518@nixpkgs.nixlore.dev> <236518.rc1225921605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236518#discussion_r1293876852
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/catdvi/default.nix b/pkgs/tools/typesetting/tex/catdvi/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  postInstall = lib.optionalString (with stdenv; buildPlatform.canExecute hostPlatform) ''
> +    mkdir -p $dev/bin
> +    ${lib.concatMapStringsSep "\n" (tool: ''
> +      cp ${tool} $dev/bin/
> +    '') buildPlatformTools}
> +  '' + ''
> +    mkdir -p $out/share
> +    ln -s ${tex}/share/texmf-var $out/share/texmf

```suggestion
```
This should become irrelevant when `catdvi` is used in `texlive.combine`, as it will know the true value of `$TEXMFSYSVAR`.
