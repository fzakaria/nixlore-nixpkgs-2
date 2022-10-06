From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-slack: 1.11.0 -> 2.0.1
Date: Thu, 06 Oct 2022 12:06:28 +0000
Message-ID: <194726.rc988960241@nixpkgs.nixlore.dev>
In-Reply-To: <194726.patch.636602675132@nixpkgs.nixlore.dev>
References: <194726@nixpkgs.nixlore.dev> <194726.patch.636602675132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194726#discussion_r988960241
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
> @@ -1,29 +1,44 @@
> [...]
> -    rev = "1.11.0";
> -    sha256 = "U1EHL1ZwcpCXA9sjya6ry/3Q+gwdQWPUDFN+wp1qjrg=";
> +    rev = version;
> +    hash = "sha256-iUoZO39v5jvskpF3Rrc0sfeNAbRlqiVa6wFOO8yWH5o=";
>    };
> +  packageJSON = ./package.json;
> +  yarnLock = ./yarn.lock;
> +  yarnNix = ./yarn.nix;

Can this use `fetchYarnDeps` instead? See [here](https://github.com/NixOS/nixpkgs/blob/27a89ba43b0fb735ce867e8ab3d2442f8cc61dad/pkgs/servers/monitoring/matrix-alertmanager/default.nix) for an example, and [here](https://github.com/NixOS/nixpkgs/blob/27a89ba43b0fb735ce867e8ab3d2442f8cc61dad/pkgs/applications/networking/instant-messengers/element/update.sh) for how to get the hash in an update script.
