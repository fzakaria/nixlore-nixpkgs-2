From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 04:55:54 +0000
Message-ID: <213201.rc1089866773@nixpkgs.nixlore.dev>
In-Reply-To: <213201.patch.244a6fcc9b3b@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.patch.244a6fcc9b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089866773
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -209,6 +215,15 @@ let
>                  rm pytest.ini
>                '';
>  
> +              udevRules = ''
> +                # Change /dev/vchiq from root:root 0600 to root:dialout  0660 for vcgencmd to work
> +                SUBSYSTEM=="vchiq", GROUP="dialout", MODE="0660"

The commit adding dialout to SupplementaryGroups https://github.com/NixOS/nixpkgs/commit/f8df7606683fc9fbce68c8c363d1318dab2ed199 says dailout is for serial devices. I do lack the domain knowledge about this, what is vchiq?
