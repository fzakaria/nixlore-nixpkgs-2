From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Wed, 02 Mar 2022 08:47:42 +0000
Message-ID: <160417.rc817468219@nixpkgs.nixlore.dev>
In-Reply-To: <160417.rc815471403@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.rc815471403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r817468219
X-GitHub-Login: steinybot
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

Yeah that's what I did in the end. I see that there is an [open issue](https://github.com/NixOS/nixpkgs/issues/111508) about this.
