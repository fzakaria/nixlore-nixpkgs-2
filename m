From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwufetch: 2.0 -> 2.1
Date: Wed, 15 Feb 2023 01:41:03 +0000
Message-ID: <216340.rc1106560543@nixpkgs.nixlore.dev>
In-Reply-To: <216340.rc1106158782@nixpkgs.nixlore.dev>
References: <216340@nixpkgs.nixlore.dev> <216340.rc1106158782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216340#discussion_r1106560543
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
> @@ -1,20 +1,25 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace uwufetch.c \
> +      --replace "/usr/lib/uwufetch" "$out/lib/uwufetch" \
> +      --replace "/usr/local/lib/uwufetch" "$out/lib/uwufetch" \
> +      --replace "/etc/uwufetch/config" "$out/etc/uwufetch/config"
> +    # fix command_path for package manager (nix-store)
> +    substituteInPlace fetch.c \
> +      --replace "/usr/bin" "/run/current-system/sw/bin"

`/usr/local/bin/brew`,  I think it's fine to keep this path
