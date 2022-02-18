From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Fri, 18 Feb 2022 16:46:21 +0000
Message-ID: <160417.rc810170110@nixpkgs.nixlore.dev>
In-Reply-To: <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810170110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,35 @@
> [...]
> +  srcVersion = builtins.replaceStrings ["."] ["_"] version;
>  
> -  src = fetchFromGitHub {
> -    owner = "gnachman";
> -    repo = "iTerm2";
> -    rev = "v${version}";
> -    sha256 = "sha256-sDCnBO7xDpecu2cSjpHwync2DVsj9EKUmgpqEVLtxRM=";
> +  src = builtins.fetchurl {

Please use fetchzip or fetchurl instead. builtins.fetchurl is forbidden for normal packages.
