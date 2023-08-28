From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.musescore-downloader: use buildNpmPackage
Date: Mon, 28 Aug 2023 14:17:29 +0000
Message-ID: <250250.rc1307488607@nixpkgs.nixlore.dev>
In-Reply-To: <250250.patch.8c9f272219be@nixpkgs.nixlore.dev>
References: <250250@nixpkgs.nixlore.dev> <250250.patch.8c9f272219be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250250#discussion_r1307488607
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/dl-librescore/default.nix b/pkgs/tools/audio/dl-librescore/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-yXreyQiIKmZEw2HcpnCW4TxCTHzdq+KuPSlFPFZy2oU=";
> +  };
> +
> +  npmDepsHash = "sha256-qKu7xViApKg/4EubS4tsZEtNoW62rpC4e6xmBugSkek=";
> +
> +  postPatch = ''
> +    # https://github.com/LibreScore/dl-librescore/pull/32

Can you hoist this comment above the `postPatch` (so it doesn't affect the drv hash) and mark it with `TODO: can be removed [insert condition here]` so it's clear when this `postPatch` can be removed?

Thank you again for this!
