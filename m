From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bareos: 17.2.7 -> 20.0.3
Date: Thu, 07 Oct 2021 20:11:05 +0000
Message-ID: <140834.rc724498107@nixpkgs.nixlore.dev>
In-Reply-To: <140834.rc724494246@nixpkgs.nixlore.dev>
References: <140834@nixpkgs.nixlore.dev> <140834.rc724494246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140834#discussion_r724498107
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bareos/default.nix b/pkgs/tools/backup/bareos/default.nix
> @@ -1,82 +1,106 @@
> [...]
> +    openssl
> +    postgresql
> +    python3
> +    readline
> +    systemd.dev
> +    zlib
> +    libxml2.dev
> +    json_c.dev

I need the .devs at configure time, otherwise cmake can't find the .h files and either fails completely, or disables chunks of functionality. For each of the deps with .dev, I checked the build with and without, and found that .dev was required to successfully use the deps.

The .devs are not needed at runtime, just the base derivation, but my assumption is Nix itself will handle trimming this list down to the runtime closure.
