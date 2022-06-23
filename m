From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.5.2 -> 1.5.3
Date: Thu, 23 Jun 2022 11:33:18 +0000
Message-ID: <176066.rc904910707@nixpkgs.nixlore.dev>
In-Reply-To: <176066.patch.a86c78d0616a@nixpkgs.nixlore.dev>
References: <176066@nixpkgs.nixlore.dev> <176066.patch.a86c78d0616a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176066#discussion_r904910707
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -17,11 +18,17 @@ fetchzip {
> [...]
> +    cp --recursive $out/OTF $out/share/fonts/opentype
> +    cp --recursive $out/TTF $out/share/fonts/truetype
> +
> +    # keep the `share' directory we've just created and the font's LICENSE
> +    # delete everything else
> +    # -mindepth 1 so we don't delete the actual $out dir
> +    # -maxdepth 1 because we're just gonna delete stuff anyway
> +    find $out -mindepth 1 -maxdepth 1 -not -name "share" -not -name "LICENSE.txt" -exec rm -r "{}" \;

This seems overkill. The source is fixed (and we have a “proof” thanks to the shasum), so there's no use being flexible in what is deleted there. It would be more transparent to:

1. `mv` resources we want to keep, under `$out/usr/share/...`
2. `rm -r` resources we do not want to keep.

But, I'll leave this change up to you, it's not a blocker for moving forward.
