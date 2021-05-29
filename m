From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf-vm: init at 0.8.1
Date: Sat, 29 May 2021 00:45:58 +0000
Message-ID: <124495.rc641865943@nixpkgs.nixlore.dev>
In-Reply-To: <124495.rc641585512@nixpkgs.nixlore.dev>
References: <124495@nixpkgs.nixlore.dev> <124495.rc641585512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124495#discussion_r641865943
X-GitHub-Login: SuperSandro2000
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

I am not sure. ``~/.nix-profile/share/asdf-vm`` is read-only on my system and is only created when installing the package, not when using it in nix-shell. We should probably hardcode this to the $out path if possible or use a path like ``~/.local/share/asdf-vm``.

```suggestion
      --set ASDF_DIR $out/share/asdf-vm
```
