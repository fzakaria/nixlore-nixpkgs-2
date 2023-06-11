From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdvi: init at 0.14
Date: Sun, 11 Jun 2023 20:43:53 +0000
Message-ID: <236518.rc1225921605@nixpkgs.nixlore.dev>
In-Reply-To: <236518.patch.b5de8f0cee98@nixpkgs.nixlore.dev>
References: <236518@nixpkgs.nixlore.dev> <236518.patch.b5de8f0cee98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236518#discussion_r1225921605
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

Assuming that hardcoding the dependency on a particular texlive combination is fine, you should not hardcode the `texmf-var` folder, rather use `kpsewhich` to find where it is. Why should it be linked to `$out/share/texmf`? Because of `texmf.cnf`? If so, you should wrap the binaries with the correct `TEXMFCNF` value, or link the `texmf.cnf` file only – whichever is more appropriate for this case.
