From: "gilacost" <gilacost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: 3.3.10 -> 4.0.1
Date: Mon, 15 Aug 2022 07:15:38 +0000
Message-ID: <186108.rc945475675@nixpkgs.nixlore.dev>
In-Reply-To: <186108.rc945443030@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev> <186108.rc945443030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108#discussion_r945475675
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -20,6 +24,20 @@ stdenv.mkDerivation rec {
> [...]
> +           head -n 1 | awk -F"*" '{print$2}' |
> +           sed -e 's/^ *//' |
> +           sed 's/Label: //g' |
> +           tr -d '\n')
> +    softwareupdate -i "$PROD" --verbose
> +    /usr/bin/make install
> +  '';
> +

Yabai 4.0.1 requires Command Line Tools for `Xcode-*.*` to be installed. I tried to replace xcrun for crun but then the CI fails because if you call crun with a clean macos it prompts you to install xcode. So, what would be a more reasonable approach my good sir 🤔?
