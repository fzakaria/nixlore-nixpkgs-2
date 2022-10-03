From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix buildVimPlugin to use pname instead of name
Date: Mon, 03 Oct 2022 18:43:19 +0000
Message-ID: <194065.rc986111161@nixpkgs.nixlore.dev>
In-Reply-To: <194065.patch.baa99f9f47ef@nixpkgs.nixlore.dev>
References: <194065@nixpkgs.nixlore.dev> <194065.patch.baa99f9f47ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194065#discussion_r986111161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -22,8 +23,7 @@ rec {
>      ...
>    }:
>      let drv = stdenv.mkDerivation (attrs // {
> -      name = namePrefix + name;
> -
> +      name = "${namePrefix}${pname}-${version}";

```suggestion
      pname = "${namePrefix}${pname};
      inherit version;
```
