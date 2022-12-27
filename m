From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 27 Dec 2022 08:55:26 +0000
Message-ID: <192285.rc1057536612@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1057405374@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1057405374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1057536612
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1074 @@
> [...]
> +
> +    ${optionalString (cfg.emojiPacks != null) ''
> +      mkdir -p $out/emoji
> +      ${concatStringsSep "\n" (mapAttrsToList
> +        (key: val: "ln -s ${escapeShellArg val} $out/emoji/${escapeShellArg key}")
> +        cfg.emojiPacks)}
> +    ''}
> +  '';

You can override the static directory derivation. I’ll add settings for a favicon and `robots.txt`.

Do you think there are any other files that should be included in the default derivation?

I am still looking for a way to make the default derivation accessible by name so that it may be wrapped in a custom derivation.
