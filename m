From: "bolasblack" <bolasblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf-vm: init at 0.8.1
Date: Fri, 28 May 2021 14:16:09 +0000
Message-ID: <124495.rc641585512@nixpkgs.nixlore.dev>
In-Reply-To: <124495.patch.892fa79371c1@nixpkgs.nixlore.dev>
References: <124495@nixpkgs.nixlore.dev> <124495.patch.892fa79371c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124495#discussion_r641585512
X-GitHub-Login: bolasblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asdf-vm/default.nix b/pkgs/tools/misc/asdf-vm/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # asdf-vm create "shim" file like this:
> +    #
> +    #    exec $ASDF_DIR/bin/asdf exec "node" "$@"
> +    #
> +    # So we shouldn't set ASDF_DIR like $out/share/asdf-vm, because $out
> +    # always change
> +    makeWrapper $out/share/asdf-vm/bin/asdf $out/bin/asdf \
> +      --run "export ASDF_DIR=\"\$HOME/.nix-profile/share/asdf-vm\""

Hi @SuperSandro2000, do you think I resolve this problem in the right way?
