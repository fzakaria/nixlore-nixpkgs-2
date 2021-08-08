From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fuzzel: update dependencies; add optional flags and switch to fetchFromGitea
Date: Sun, 08 Aug 2021 03:16:27 +0000
Message-ID: <133078.rc684707034@nixpkgs.nixlore.dev>
In-Reply-To: <133078.rc684706604@nixpkgs.nixlore.dev>
References: <133078@nixpkgs.nixlore.dev> <133078.rc684706604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133078#discussion_r684707034
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -1,22 +1,76 @@
> [...]
> -  src = fetchzip {
> -    url = "https://codeberg.org/dnkl/fuzzel/archive/${version}.tar.gz";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "dnkl";
> +    repo = "fuzzel";
> +    rev = version;
>      sha256 = "sha256-JW5sAlTprSRIdFbmSaUreGtNccERgQMGEW+WCSscYQk=";

yes, I did verify the checksum, because `fetchFromGitHub` by default disable fetching submodules, I believe `fetchzip` and `fetchFromGitea` perform the same download.
