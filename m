From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 31 Jul 2020 20:39:19 +0000
Message-ID: <93365.rc463824687@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456686539@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456686539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r463824687
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  spacevimdir = writeTextDir "/init.toml" config;
> +
> +  spacevim = mkDerivation {
> +    name = "spacevim";
> +    src = fetchFromGitHub {
> +      owner = "SpaceVim";
> +      repo = "SpaceVim";
> +      rev = "c937c0e2fd37207c36c8c5e53b36c41d7222fee6";

my argument was that changing the pname essentially "changes the package" as far as repology is concerned, which is weird to have packages move in and out of unique categorization. Having the version contain `unstable` at least keeps the package name the same.

Then again, this convention was first used when `name = "pkg-${version}";` was still very common, and there wasn't a clear delineation between pname and version established.
