From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unigine-superposition: init at 1.1
Date: Mon, 21 Mar 2022 06:24:24 +0000
Message-ID: <163820.rc830784067@nixpkgs.nixlore.dev>
In-Reply-To: <163820.rc830650878@nixpkgs.nixlore.dev>
References: <163820@nixpkgs.nixlore.dev> <163820.rc830650878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163820#discussion_r830784067
X-GitHub-Login: barinov274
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

Builder called die: makeWrapper doesn't understand the arg --chdir
