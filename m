From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix buildVimPlugin to use pname instead of name
Date: Mon, 03 Oct 2022 18:43:45 +0000
Message-ID: <194065.rc986111455@nixpkgs.nixlore.dev>
In-Reply-To: <194065.rc985256724@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev> <194065.rc985256724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065#discussion_r986111455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -9,7 +9,8 @@
>  
>  rec {
>    buildVimPlugin = attrs@{
> -    name ? "${attrs.pname}-${attrs.version}",
> +    pname,
> +    version ? "«version-missing»",

```suggestion
    version ? "unknown",
```
