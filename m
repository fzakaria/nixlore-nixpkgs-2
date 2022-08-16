From: "gilacost" <gilacost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: 3.3.10 -> 4.0.1
Date: Tue, 16 Aug 2022 06:22:22 +0000
Message-ID: <186108.rc946377755@nixpkgs.nixlore.dev>
In-Reply-To: <186108.rc945443030@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev> <186108.rc945443030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108#discussion_r946377755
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

Thanks for your reviews! 
I wonder how did you know that that docs are from the macOS12 SDK 😋. Do you reckon you could guide me into bringing this sdk into nixpgks? I think this one can be closed for the time being. What do you think?
