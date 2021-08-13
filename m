From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Fri, 13 Aug 2021 20:57:31 +0000
Message-ID: <133785.rc688777261@nixpkgs.nixlore.dev>
In-Reply-To: <133785.rc688679022@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev> <133785.rc688679022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#discussion_r688777261
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -1618,8 +1618,8 @@ plenary-nvim = buildLuarocksPackage {
>    version = "scm-1";
>  
>    knownRockspec = (fetchurl {
> -    url    = "https://luarocks.org/plenary.nvim-scm-1.rockspec";
> -    sha256 = "1xgqq0skg3vxahlnh1libc5dvhafp11k6k8cs65jcr9sw6xjycwh";
> +    url    = "https://raw.githubusercontent.com/nvim-lua/plenary.nvim/master/plenary.nvim-scm-1.rockspec";

I haven't looked but I guess the `update-luarocks-packages` script which generates this file is supposed to deal with this. Every single other occurrence of `githubusercontent.com` in the file points to `master` too. I guess it's an artifact of the update script and should be fixed in the way you suggest.
