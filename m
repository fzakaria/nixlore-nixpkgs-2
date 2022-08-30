From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] env-lscolors: init at unstable-2021-07-27
Date: Tue, 30 Aug 2022 15:45:35 +0000
Message-ID: <148145.rc958650044@nixpkgs.nixlore.dev>
In-Reply-To: <148145.patch.aeb85cafef67@nixpkgs.nixlore.dev>
References: <148145@nixpkgs.nixlore.dev> <148145.patch.aeb85cafef67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148145#discussion_r958650044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/env-lscolors/default.nix b/pkgs/tools/misc/env-lscolors/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    eval "$(dircolors LS_COLORS)"
> +    mkdir -p $out/share/env-lscolors/env $out/etc/profile.d
> +    echo "$LS_COLORS" > $out/share/env-lscolors/env/LS_COLORS
> +    cat << EOF > $out/etc/profile.d/env-lscolors.sh
> +    lscolors_init() {
> +      export LS_COLORS=\`cat $out/share/env-lscolors/env/LS_COLORS\`
> +    }
> +    EOF

```suggestion
    mkdir -p $out/share/lscolors
    cp LS_COLORS $out/share/lscolors/LS_COLORS
    dircolors -b LS_COLORS > $out/share/lscolors/lscolors.sh
```
we only really need this.
