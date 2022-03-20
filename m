From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unigine-superposition: init at 1.1
Date: Sun, 20 Mar 2022 17:49:41 +0000
Message-ID: <163820.rc830650878@nixpkgs.nixlore.dev>
In-Reply-To: <163820.patch.a9c0d8744dfc@nixpkgs.nixlore.dev>
References: <163820@nixpkgs.nixlore.dev> <163820.patch.a9c0d8744dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163820#discussion_r830650878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    mkdir $out/bin
> +
> +    cp -r $name/* $out/lib/unigine/superposition/
> +
> +    echo "exec $out/lib/unigine/superposition/Superposition" >> $out/bin/superposition
> +    chmod +x $out/bin/superposition
> +
> +    wrapProgram $out/lib/unigine/superposition/Superposition --set QT_XKB_CONFIG_ROOT ${xkeyboard_config} --run "cd $out/lib/unigine/superposition/"

```suggestion
    wrapProgram $out/lib/unigine/superposition/Superposition \
      --set QT_XKB_CONFIG_ROOT ${xkeyboard_config} \
      --chdir $out/lib/unigine/superposition/
```
