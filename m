From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newman: init at 5.2.0
Date: Fri, 11 Sep 2020 10:02:38 +0000
Message-ID: <92986.rc486942255@nixpkgs.nixlore.dev>
In-Reply-To: <92986.patch.554c1c4c24a2@nixpkgs.nixlore.dev>
References: <92986@nixpkgs.nixlore.dev> <92986.patch.554c1c4c24a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92986#discussion_r486942255
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/newman/generate-dependencies.sh b/pkgs/development/web/newman/generate-dependencies.sh
> @@ -0,0 +1,9 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix
> +
> +node2nix \
> +  --node-env ../../node-packages/node-env.nix \

I know many standalone node packages use this, but I think it's not needed. My gut feeling tells me it should be a different node-env for each such package.
