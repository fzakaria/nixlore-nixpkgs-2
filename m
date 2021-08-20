From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Fri, 20 Aug 2021 19:03:11 +0000
Message-ID: <106574.rc693160300@nixpkgs.nixlore.dev>
In-Reply-To: <106574.rc540344713@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.rc540344713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r693160300
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -0,0 +1,281 @@
> [...]
> +        ''
> +          (
> +            echo '{ imports = ['
> +            printf "(%s)\n" "$(cat ${fileSystemsCfgFile})";
> +            printf "(%s)\n" "$(cat ${configFile})";
> +            echo ']; }'
> +          ) > $out
> +        '';

Resolved by synthesizing fileSystems from the datasets argument provided at provision time..
