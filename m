From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sat, 18 Jul 2020 12:44:31 +0000
Message-ID: <93365.rc456786540@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456786540
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # SpaceVim finds them and does not auto download them to
> +    # ~/.cache/vimfiles/repos
> +    vimrcConfig.packages.myVimPackage = with vimPlugins; { start = [ ]; };
> +  };
> +  spacevimdir = writeTextDir "/init.toml" config;
> +in mkDerivation {
> +  name = "spacevim";
> +  src = fetchFromGitHub {

The `pname` should be `spacevim-unstable` and the version should be in the format `YYYY-mm-dd` if no tags are available.
