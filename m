From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sd-image: make firmware partition reproducible, sd-image, dvd-image: get rid of faketime related warnings
Date: Fri, 19 Aug 2022 13:20:51 +0000
Message-ID: <158967.rc950183296@nixpkgs.nixlore.dev>
In-Reply-To: <158967.rc950175241@nixpkgs.nixlore.dev>
References: <158967@nixpkgs.nixlore.dev> <158967.rc950175241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158967#discussion_r950183296
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -219,14 +219,24 @@ in
> [...]
> +        (cd firmware;
> +        # Force a fixed order in mcopy for better determinism, and avoid file globbing
> +        for d in $(find . -type d -mindepth 1 | sort); do
> +          faketime "2000-01-01 00:00:00" mmd -i ../firmware_part.img "::/$d"
> +        done
> +        for f in $(find . -type f | sort); do
> +          mcopy -pvm -i ../firmware_part.img "$f" "::/$f"
> +        done)

Not the original author; I know this subshell trick as a common idiom to restrict the scope of `cd`
