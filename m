From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 16:40:36 +0000
Message-ID: <191733.rc973746757@nixpkgs.nixlore.dev>
In-Reply-To: <191733.patch.dc5967b13235@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev> <191733.patch.dc5967b13235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#discussion_r973746757
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -170,8 +170,8 @@ let
>            throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"
>          else
>            lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or {}));
> -      genPlugin = packageName: {start ? [], opt?[]}:
> -        start ++ opt;
> +      genPlugin = packageName: {start ? [], opt ? []}:
> +        (map (p: { plugin = p; optional = false; }) start) ++ (map (p: { plugin = p; optional = true; }) opt);

optional = false is the default so no need to enforce it for start.
