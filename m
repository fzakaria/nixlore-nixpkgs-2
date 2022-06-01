From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Add passthru, and change some pre/post hooks
Date: Wed, 01 Jun 2022 16:04:05 +0000
Message-ID: <175749.rc886982308@nixpkgs.nixlore.dev>
In-Reply-To: <175749.rc886910864@nixpkgs.nixlore.dev>
References: <175749@nixpkgs.nixlore.dev> <175749.rc886910864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175749#discussion_r886982308
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -9,13 +9,15 @@
>  , icu
>  , fontconfig
>  , lua
> +# Use this to override the lua environment used by sile
> +, luaEnv ? null

For the sake of the default packages yes I think you can (as we were doing up until this PR). I think the issue is that this method makes it very difficult to modify the lua downstream in the Nix Flake for the project ... we can't add new Lua dependencies in the Flake as only the modifications since the last stable release. Background here: https://github.com/sile-typesetter/sile/issues/1388#issuecomment-1143413539
