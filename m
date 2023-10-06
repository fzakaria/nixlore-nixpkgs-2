From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: match stale ids by subtracting in jq
Date: Fri, 06 Oct 2023 09:23:24 +0000
Message-ID: <259259.rc1348470205@nixpkgs.nixlore.dev>
In-Reply-To: <259259.patch.82b59a8fb233@nixpkgs.nixlore.dev>
References: <259259@nixpkgs.nixlore.dev> <259259.patch.82b59a8fb233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259259#discussion_r1348470205
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -100,13 +100,13 @@ let
> [...]
> -          fi
> +        stale_${conf_type}_ids="$(curl -X GET ${s.baseAddress} | ${jq} \
> +          --argjson new_ids ${lib.escapeShellArg (builtins.toJSON s.new_conf_IDs)} \
> +          --raw-output \
> +          '[.[].${s.GET_IdAttrName}] - $new_ids | .[]'
> +        )"
> +        for id in ''${stale_${conf_type}_ids}; do
> +          curl -X DELETE ${s.baseAddress}/$id

Oh when I ran `git show` previously I didn't notice this change was done in a commit of it's own. This one looks very good. I wonder why it isn't enough to fix the issue.
