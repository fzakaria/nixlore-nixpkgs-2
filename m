From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Mon, 28 Feb 2022 12:22:31 +0000
Message-ID: <160417.rc815840922@nixpkgs.nixlore.dev>
In-Reply-To: <160417.rc815471403@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.rc815471403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r815840922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,41 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "gnachman";
> -    repo = "iTerm2";
> -    rev = "v${version}";
> -    sha256 = "sha256-sDCnBO7xDpecu2cSjpHwync2DVsj9EKUmgpqEVLtxRM=";
> +  src = fetchzip {
> +    url = "https://iterm2.com/downloads/stable/iTerm2-${lib.replaceStrings ["."] ["_"] version}.zip";
> +    sha256 = "sha256-ZE/uYBKB2popdIdZWA8AvyJiwMzt32u6u/H/AyNcoVo=";

Just put in a wrong hash and replace it with the one reported by nix-build.
