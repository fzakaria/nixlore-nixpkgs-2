From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-fzy-native-nvim: init at 2021-01-02
Date: Sun, 10 Jan 2021 12:56:17 +0000
Message-ID: <108264.rc554563782@nixpkgs.nixlore.dev>
In-Reply-To: <108264.patch.8a89b8789a75@nixpkgs.nixlore.dev>
References: <108264@nixpkgs.nixlore.dev> <108264.patch.8a89b8789a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108264#discussion_r554563782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -661,6 +661,32 @@ self: super: {
> [...]
> +            src = "${old.src}/${fzy-lua-native-path}";
> +            # remove pre-compiled binaries
> +            preBuild = "rm -rf static/*";
> +            installPhase =
> +              ''
> +                install -Dm 444 -t $out/static static/*
> +                install -Dm 444 -t $out/lua lua/*
> +              '';

```suggestion
            installPhase = ''
              install -Dm 444 -t $out/static static/*
              install -Dm 444 -t $out/lua lua/*
            '';
```
