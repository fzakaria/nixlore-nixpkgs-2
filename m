From: "an-empty-string" <an-empty-string@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comic-mono: init at 2020-12-28
Date: Sun, 28 Nov 2021 21:55:19 +0000
Message-ID: <147773.rc757956575@nixpkgs.nixlore.dev>
In-Reply-To: <147773.rc757955370@nixpkgs.nixlore.dev>
References: <147773@nixpkgs.nixlore.dev> <147773.rc757955370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147773#discussion_r757956575
X-GitHub-Login: an-empty-string
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/comic-mono/default.nix b/pkgs/data/fonts/comic-mono/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  rev = "9a96d04cdd2919964169192e7d9de5012ef66de4";
> +
> +  postFetch = ''
> +    mkdir -p $out/share/fonts
> +    tar -z -f $downloadedFile --wildcards -x \*.ttf --one-top-level=$out/share/fonts
> +
> +    mkdir -p $out/etc/fonts/conf.d
> +    cp ${./comic-mono-weight.conf} $out/etc/fonts/conf.d/30-comic-mono.conf

Thanks, fixed!
