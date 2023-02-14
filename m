From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwufetch: 2.0 -> 2.1
Date: Tue, 14 Feb 2023 17:48:25 +0000
Message-ID: <216340.rc1106158782@nixpkgs.nixlore.dev>
In-Reply-To: <216340.patch.c7c8258c27c4@nixpkgs.nixlore.dev>
References: <216340@nixpkgs.nixlore.dev> <216340.patch.c7c8258c27c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216340#discussion_r1106158782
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

for darwin, the `PKGPATH` is `"/usr/local/bin"`. Do we know what the proper substitute would be?
