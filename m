From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Sun, 22 Jan 2023 15:06:44 +0000
Message-ID: <210666.rc1083471267@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1082624612@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1082624612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1083471267
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +
> +  version = "4.3.0";
> +
> +  checkType = with types;
> +    submodule {
> +      freeformType = settingsFormat.type.nestedTypes.elemType;
> +
> +      options.enabled = mkEnableOption (mdDoc "this activity check");

changing the default sounds like the friendlier thing to do. would guess that autosuspend has some amount of internal default config and defaulting to disabled makes it easier to handle all of that, but in a nixos configs there's a quite clear intent that when something is written down it should do something. unfortunately it's kind of hard to find example of other tools that behave like autosuspend, but that might also be counted as an argument to flip the default?
