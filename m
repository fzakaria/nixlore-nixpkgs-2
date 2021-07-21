From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 21 Jul 2021 08:26:07 +0000
Message-ID: <130105.rc673766359@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc673241448@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc673241448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r673766359
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +        $out/opt/${binaryName}/${binaryName}
> +
> +    wrapProgram $out/opt/${binaryName}/${binaryName} \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}
> +
> +    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/

Maybe we need it, maybe not. As stated earlier I took what the `discord` package is doing. I actually expect other stuff to be non-optimal here, too. But also keep in mind that this package wants to be built from source at some point (in the future) anyway.
