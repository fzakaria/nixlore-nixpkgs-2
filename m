From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] source-han-*: install instead of ln
Date: Thu, 30 Sep 2021 10:58:44 +0000
Message-ID: <139789.rc719293475@nixpkgs.nixlore.dev>
In-Reply-To: <139789.rc718878015@nixpkgs.nixlore.dev>
References: <139789@nixpkgs.nixlore.dev> <139789.rc718878015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139789#discussion_r719293475
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/source-han/default.nix b/pkgs/data/fonts/source-han/default.nix
> @@ -1,27 +1,28 @@
> [...]
> +    family,
> +    description,
> +    rev,
> +    sha256,
> +    postFetch ? ''
> +      install -m444 -Dt $out/share/fonts/opentype/source-han-${family} $downloadedFile
> +    '',
> +    zip ? ""

Thanks! I tested with nixfmt but the result looks worse. nixpkgs -fmt works better for me.
