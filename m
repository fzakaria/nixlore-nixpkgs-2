From: "bolasblack" <bolasblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf-vm: init at 0.8.1
Date: Wed, 02 Jun 2021 15:41:29 +0000
Message-ID: <124495.rc644089568@nixpkgs.nixlore.dev>
In-Reply-To: <124495.rc641585512@nixpkgs.nixlore.dev>
References: <124495@nixpkgs.nixlore.dev> <124495.rc641585512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124495#discussion_r644089568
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

I see, I tried a new idea (you can see my new temporary commit), but it's only working when upgraded asdf-vm and execute `asdf` command at first. If I use asdf-vm 0.7.8 installed nodejs, then upgrade asdf-vm, then execute `nix-collect-garbage`, then execute `node` immediately, shell will throw an error like `/nix/store/gmkxfwl44lxfr9li8bk9f0qdr5xz8vpv-asdf-vm-0.7.8/share/asdf-vm/bin/asdf: No such file or directory`

And also, I realized that `echo "source $out/share/asdf-vm/asdf.sh" > $out/etc/profile.d/asdf.sh` not working in nix-shell, but it is very important for asdf-vm 😂 

Do you have any good idea to resolve those problems?
