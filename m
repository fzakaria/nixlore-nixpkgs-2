From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Mon, 26 Dec 2022 09:24:39 +0000
Message-ID: <207108.rc1057156211@nixpkgs.nixlore.dev>
In-Reply-To: <207108.rc1056987994@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.rc1056987994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1057156211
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

The use-case of this script is:
 - link everything from `${nix}` except for `/bin/nix`, `/bin/nix-build`, `/bin/nix-shell`
 - so we can link every directory other than `/bin`
 - we can link every file in `/bin` except for those three

I don't think a shorter or more straightforward script can be written than this, even with `lndir`.
