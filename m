From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Mon, 31 Oct 2022 23:07:51 +0000
Message-ID: <198317.rc1009944179@nixpkgs.nixlore.dev>
In-Reply-To: <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev> <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#discussion_r1009944179
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/dotd.nix b/nixos/modules/config/dotd.nix
> @@ -0,0 +1,66 @@
> [...]
> +            DOTD_FOLDER = "${key}.d";
> +          };
> +          script = ''
> +            while true; do
> +              echo Someone accessed the named pipe >&2
> +              ls -1 "$DOTD_FOLDER" | sort | while read file; do
> +                cat "$DOTD_FOLDER/$file"
> +              done > "$DOTD_FILE"

This really look like a extremely specific use case. I am still not sure why we would want to have this inside nixpkgs.
