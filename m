From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chataigne: init at 1.8.0
Date: Sun, 08 Aug 2021 14:24:30 +0000
Message-ID: <131872.rc684782994@nixpkgs.nixlore.dev>
In-Reply-To: <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
References: <131872@nixpkgs.nixlore.dev> <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131872#discussion_r684782994
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chataigne/default.nix b/pkgs/applications/misc/chataigne/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +let
> +  pname = "chataigne";
> +  version = "1.8.0";
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://benjamin.kuperberg.fr/chataigne/user/data/Chataigne-linux-x64-1.8.0.AppImage";
> +    name="${pname}-${version}.AppImage";

Could you run `nixpkgs-fmt` to fix this? Off the top of my head:

    nix-shell -p nixpkgs-fmt -I nixpkgs=~/src/nixpkgs   # or similar
    nixpkgs-fmt FILENAME
