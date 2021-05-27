From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf-vm: init at 0.8.1
Date: Thu, 27 May 2021 02:33:05 +0000
Message-ID: <124495.rc640245855@nixpkgs.nixlore.dev>
In-Reply-To: <124495.patch.892fa79371c1@nixpkgs.nixlore.dev>
References: <124495@nixpkgs.nixlore.dev> <124495.patch.892fa79371c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124495#discussion_r640245855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asdf-vm/default.nix b/pkgs/tools/misc/asdf-vm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    echo "source $out/share/asdf-vm/asdf.sh" > $out/etc/profile.d/asdf.sh
> +
> +    mkdir -p $out/bin
> +    makeWrapper $out/share/asdf-vm/bin/asdf $out/bin/asdf --set ASDF_DIR $out/share/asdf-vm
> +
> +    installShellCompletion --zsh --name _asdf completions/_asdf
> +    installShellCompletion --fish --name asdf.fish completions/asdf.fish
> +    installShellCompletion --bash --name asdf.bash completions/asdf.bash

```suggestion
    installShellCompletion --cmd asdf \
      --zsh completions/_asdf
      --fish completions/asdf.fish
      --bash completions/asdf.bash
```
