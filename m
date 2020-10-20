From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Tue, 20 Oct 2020 08:02:35 +0000
Message-ID: <101083.rc508290764@nixpkgs.nixlore.dev>
In-Reply-To: <101083.rc508063178@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.rc508063178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508290764
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +let
> +  updateScript = writeScript "unstable-update-script.sh" ''
> +    #! ${stdenv.shell}
> +    set -ex
> +
> +    attr_path="$1"
> +    url="$2"

Do you mean by running `nix-instantiate` in the script? Well, u-s-v already does it multiple times, so I guess it doesn't hurt to do it one more
