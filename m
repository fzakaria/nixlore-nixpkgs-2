From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Fri, 01 Nov 2024 00:10:43 +0000
Message-ID: <208029.rc1825298306@nixpkgs.nixlore.dev>
In-Reply-To: <208029.patch.b76a1489b658@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev> <208029.patch.b76a1489b658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029#discussion_r1825298306
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -674,10 +674,7 @@ self: super: {
>    });
>  
>    nvim-teal-maker = super.nvim-teal-maker.overrideAttrs (old: {
> -    postPatch = ''
> -      substituteInPlace lua/tealmaker/init.lua \
> -        --replace cyan ${luaPackages.cyan}/bin/cyan
> -    '';
> +    passthru.pathDependencies = [ luaPackages.cyan ];

~~Can you elaborate on this change. How does it replicate the `substituteInPlace` from the previous diff?~~

Ah I see, this passes the derivation directly into makeWrapper, very cool, but a little bit indirect. I think some form of propagated deps may be better here.
