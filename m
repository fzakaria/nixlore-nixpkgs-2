From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 17 Jul 2020 21:43:51 +0000
Message-ID: <93365.rc456686995@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456686995
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # Not clear at the moment how to import plugins such that
> +    # SpaceVim finds them and does not auto download them to
> +    # ~/.cache/vimfiles/repos
> +    vimrcConfig.packages.myVimPackage = with vimPlugins; { start = [ ]; };
> +  };
> +  spacevimdir = writeTextDir "/init.toml" config;
> +
> +  spacevim = mkDerivation {

Redundant `let` binding, just do `let ... in mkDerivation { ... }` instead
