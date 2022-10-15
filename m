From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: only include binaries meant for public use (exclude demos)
Date: Sat, 15 Oct 2022 12:40:28 +0000
Message-ID: <195464.rc996301352@nixpkgs.nixlore.dev>
In-Reply-To: <195464.patch.fac8273a4a29@nixpkgs.nixlore.dev>
References: <195464@nixpkgs.nixlore.dev> <195464.patch.fac8273a4a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195464#discussion_r996301352
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -14,6 +14,27 @@ buildGoModule rec {
> [...]
> +    "cmd/dendrite-polylith-multi"
> +    # admin tools
> +    "cmd/create-account"
> +    "cmd/generate-config"
> +    "cmd/generate-keys"
> +    "cmd/resolve-state"
> +    ## seems to be a debugging tool, do we need this?
> +    # "cmd/furl"

Described as "like `curl`, but for federation requests" (https://github.com/matrix-org/dendrite/pull/1482). This would allow you to pose as a homeserver and send arbitrary requests to other homeservers.

I think you'd really only need this if you are a homeserver developer (<0.01% of users).
