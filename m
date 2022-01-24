From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 6.3.0 -> 6.3.1
Date: Mon, 24 Jan 2022 00:19:06 +0000
Message-ID: <156398.rc790353259@nixpkgs.nixlore.dev>
In-Reply-To: <156398.patch.ee4d2434528c@nixpkgs.nixlore.dev>
References: <156398@nixpkgs.nixlore.dev> <156398.patch.ee4d2434528c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156398#discussion_r790353259
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -76,6 +76,9 @@ let
>          mattermost/fonts \
>          mattermost/templates \
>          mattermost/config
> +
> +      # For some reason a bunch of these files are +x...
> +      find $out -type f -exec chmod -x {} \;

Hopefully we won't need to do this when we're building the frontend on our own. Eventually...
