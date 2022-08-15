From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: 3.3.10 -> 4.0.1
Date: Mon, 15 Aug 2022 19:31:14 +0000
Message-ID: <186108.rc946060299@nixpkgs.nixlore.dev>
In-Reply-To: <186108.rc945443030@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev> <186108.rc945443030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108#discussion_r946060299
X-GitHub-Login: smancill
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

It requires the macOS 12 SDK:

https://developer.apple.com/documentation/appkit/nsscreen/3882821-safeareainsets.

It won't build on current nixpkgs, where only these SDKs are available:

https://github.com/NixOS/nixpkgs/blob/af9e00071d0971eb292fd5abef334e66eda3cb69/pkgs/top-level/darwin-packages.nix#L35-L42
