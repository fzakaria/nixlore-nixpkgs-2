From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/mastodon:_replace_mastodon-env_with_a_pro?= =?utf-8?q?per_wrapper_mastodon-t=E2=80=A6?=
Date: Sat, 03 Dec 2022 03:42:30 +0000
Message-ID: <203825.rc1038686547@nixpkgs.nixlore.dev>
In-Reply-To: <203825.rc1037097181@nixpkgs.nixlore.dev>
References: <203825@nixpkgs.nixlore.dev> <203825.rc1037097181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203825#discussion_r1038686547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -92,12 +92,18 @@ let
>        ] else []
>      ) env))));
>  
> -  mastodonEnv = pkgs.writeShellScriptBin "mastodon-env" ''
> +  mastodonTootctl = pkgs.writeShellScriptBin "mastodon-tootctl" ''

Not sure how easy that would be since so far every wrapper, mastodon-tootctl, nextcloud-occ and healthchecks-manage is very different except for the sudo part.
