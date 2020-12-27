From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: use attrs instead of plain text
Date: Sun, 27 Dec 2020 18:30:58 +0000
Message-ID: <107724.rc549149491@nixpkgs.nixlore.dev>
In-Reply-To: <107724.patch.8ae4f3c5f0d4@nixpkgs.nixlore.dev>
References: <107724@nixpkgs.nixlore.dev> <107724.patch.8ae4f3c5f0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107724#discussion_r549149491
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -1,97 +1,95 @@
> [...]
> +      [ "services" "xserver" "displayManager" "sddm" "autoLogin" "enable" ]
> +      [ "services" "xserver" "displayManager" "autoLogin" "enable" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "services" "xserver" "displayManager" "sddm" "autoLogin" "user" ]
> +      [ "services" "xserver" "displayManager" "autoLogin" "user" ]
> +    )
> +    (mkRenamedOptionModule

Different type so you should use `mkRemovedOptionModule` and mention the new option.
