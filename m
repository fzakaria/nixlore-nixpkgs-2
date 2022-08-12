From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Fri, 12 Aug 2022 03:14:37 +0000
Message-ID: <185664.rc944083118@nixpkgs.nixlore.dev>
In-Reply-To: <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev> <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#discussion_r944083118
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/colemak-dh/default.nix b/pkgs/data/misc/colemak-dh/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sparseCheckout = "console";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/keymaps/i386/
> +    gzip -r .
> +    cp -r ./console $out/share/keymaps/i386/colemak
> +  '';

1. Please `runHook preInstall` and `runHook postInstall` here.
2. I think you should change the `gzip` call to `gzip -r ./console` or similar, since I don't think we want to spend the "time" gzipping the README and license 🙂 (Git sparse checkouts always include the top level files, in addition to the directories selected to sparse checkout).
