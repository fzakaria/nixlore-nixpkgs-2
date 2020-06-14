From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sun, 14 Jun 2020 11:20:24 +0000
Message-ID: <90257.rc439818995@nixpkgs.nixlore.dev>
In-Reply-To: <90257.patch.61597f8734cc@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev> <90257.patch.61597f8734cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257#discussion_r439818995
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -40,6 +40,12 @@
>  DEFAULT_OUT = ROOT.joinpath("generated.nix")
>  DEPRECATED = ROOT.joinpath("deprecated.json")
>  
> +# When updating without cache, generate a token here:
> +# https://github.com/settings/tokens
> +# and paste it, to get a rate-limit high enough for the script to complete
> +# in reasonable time:
> +OAUTH_TOKEN = None

The script previously explicitly avoided the GitHub API because of the rate limiting. Requiring every contributor to generate & set an oauth token is a significant change. I'm not entirely sure its worth the benefit.
