From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackett: 0.18.925 -> 0.19.147
Date: Thu, 28 Oct 2021 16:20:43 +0000
Message-ID: <143400.rc738555380@nixpkgs.nixlore.dev>
In-Reply-To: <143400.patch.27a073b2ecec@nixpkgs.nixlore.dev>
References: <143400@nixpkgs.nixlore.dev> <143400.patch.27a073b2ecec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143400#discussion_r738555380
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
> @@ -1,30 +1,82 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/jackett}
> +    cp -r * $out/share/jackett
> +    makeWrapper $out/share/jackett/jackett $out/bin/jackett \
> +      --set DOTNET_SYSTEM_GLOBALIZATION_INVARIANT 1 \
> +      --set LD_LIBRARY_PATH LD_LIBRARY_PATH:$libssl/lib
>    '';

You may need to add a symlink called `Jackett` with a capital J to avoid any breaking change with the systemd service
