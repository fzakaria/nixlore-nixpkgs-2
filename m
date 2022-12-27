From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 27 Dec 2022 02:27:19 +0000
Message-ID: <192285.rc1057405374@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1057405374
X-GitHub-Login: yayayayaka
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

I used to have a favicon and other files in my static directory to customize my instance. It would be nice to have an option to include those again.
