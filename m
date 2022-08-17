From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: 3.3.10 -> 4.0.1
Date: Wed, 17 Aug 2022 12:52:16 +0000
Message-ID: <186108.rc947891914@nixpkgs.nixlore.dev>
In-Reply-To: <186108.rc945443030@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev> <186108.rc945443030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108#discussion_r947891914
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

The documentation shows in which version is supported:
https://user-images.githubusercontent.com/238528/185134616-c6908bf4-d4af-459d-9a9b-1d3872db4c20.png

I don't have enough knowledge to work in the macOS SDKs for nixpkgs, so I cannot comment about it. Only a few people can handle that work.
