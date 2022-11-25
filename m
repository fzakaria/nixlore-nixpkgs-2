From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 25 Nov 2022 09:18:43 +0000
Message-ID: <117126.rc1032158815@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1032158815
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon/mastodon-std.nix b/nixos/tests/web-apps/mastodon/mastodon-std.nix
> @@ -144,8 +142,12 @@ in
> [...]
>  
> -    # Check Mastodon version from remote client
> +    # Check that mastodon-media-auto-remove is scheduled
> +    server.succeed("systemctl status mastodon-media-auto-remove.timer")
> +
> +    # Check work Mastodon from remote client
>      client.succeed("curl --fail https://mastodon.local/api/v1/instance | jq -r '.version' | grep '${pkgs.mastodon.version}'")
> +    client.succeed("curl --fail $(curl https://mastodon.local/api/v1/instance 2> /dev/null | jq -r .thumbnail) --output /dev/null")

This is good, but it's orthogonal to this PR. Maybe we can merge this, and all other changes that are unrelated to the remote db first in a separate PR? It would be easier because those are changes that everyone can easily agree upon, so it would be merged quicker.
