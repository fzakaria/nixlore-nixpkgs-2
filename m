From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Sat, 18 Jun 2022 19:32:17 +0000
Message-ID: <178180.rc901008552@nixpkgs.nixlore.dev>
In-Reply-To: <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev> <178180.patch.eff864d58067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#discussion_r901008552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -566,4 +560,21 @@ rec {
>        nativePlugins = lib.concatMap ({start?[], opt?[], knownPlugins?vimPlugins}: start++opt) nativePluginsConfigs;
>      in
>        nativePlugins ++ nonNativePlugins;
> +
> +  toVimPlugin = drv:
> +    drv.overrideAttrs(oldAttrs: {
> +      # dont move the "doc" folder since vim expects it
> +      forceShare= [ "man" "info" ];

```suggestion
      forceShare = [ "man" "info" ];
```
