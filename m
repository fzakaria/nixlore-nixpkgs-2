From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Mon, 26 Dec 2022 09:20:46 +0000
Message-ID: <207108.rc1057154684@nixpkgs.nixlore.dev>
In-Reply-To: <207108.rc1056987994@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.rc1056987994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1057154684
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ln -s $out/bin/nix $out/bin/nix-build
> +    ln -s $out/bin/nix $out/bin/nix-shell
> +    ls ${nix} | while read d; do
> +      [ -e "$out/$d" ] || ln -s ${nix}/$d $out/$d
> +    done
> +    ls ${nix}/bin | while read b; do
> +      [ -e $out/bin/$b ] || ln -s ${nix}/bin/$b $out/bin/$b
> +    done

`for file in <directory>` doesn't actually go through the contents of the directory, it just iterates the single element, namely `<directory>`.
You might have meant `for file in <directory>/*`, but the problem with that is that I'm only interested in the basename of the discovered files.

The reason for the file existing check is that some files, namely `nix`, `nix-build`, and `nix-shell`, are linked separately, and this loop allows us to easily skip over them.
