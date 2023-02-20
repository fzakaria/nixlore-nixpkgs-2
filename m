From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwufetch: 2.0 -> 2.1
Date: Mon, 20 Feb 2023 18:00:19 +0000
Message-ID: <216340.rc1112224014@nixpkgs.nixlore.dev>
In-Reply-To: <216340.rc1106158782@nixpkgs.nixlore.dev>
References: <216340@nixpkgs.nixlore.dev> <216340.rc1106158782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216340#discussion_r1112224014
X-GitHub-Login: bbjubjub2494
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

resolved
