From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: include plugins in wrapper again
Date: Thu, 01 Sep 2022 22:49:36 +0000
Message-ID: <189351.rc961160123@nixpkgs.nixlore.dev>
In-Reply-To: <189351.patch.c5e6fb193b3d@nixpkgs.nixlore.dev>
References: <189351@nixpkgs.nixlore.dev> <189351.patch.c5e6fb193b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189351#discussion_r961160123
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
> @@ -19,13 +19,20 @@ symlinkJoin {
> [...]
> -    in concatStringsSep " " wrapCommand;
> +    in ''
> +    ${concatStringsSep " " wrapCommandLine}
> +
> +    # Remove unused obs-plugins dir to not cause confusion
> +    rm -r $out/share/obs/obs-plugins
> +    # Leave some breadcrumbs
> +    echo 'Plugins are at ${pluginsJoined}/share/obs-plugins' > $out/share/obs/obs-plugins-README

```suggestion
    echo 'Plugins are at ${pluginsJoined}/share/obs/obs-plugins' > $out/share/obs/obs-plugins-README
```
