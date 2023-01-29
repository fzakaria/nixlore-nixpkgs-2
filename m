From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Octoprint vcgencmd patch
Date: Sun, 29 Jan 2023 05:05:41 +0000
Message-ID: <213201.rc1089868162@nixpkgs.nixlore.dev>
In-Reply-To: <213201.rc1089866773@nixpkgs.nixlore.dev>
References: <213201@nixpkgs.nixlore.dev> <213201.rc1089866773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213201#discussion_r1089868162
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

Can we use ACL to grant only `octoprint` access to vchiq. `tmpfiles.d` can be used to set ACL on files.
