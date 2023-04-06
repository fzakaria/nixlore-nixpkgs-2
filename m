From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 00:14:47 +0000
Message-ID: <221750.rc1159164746@nixpkgs.nixlore.dev>
In-Reply-To: <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159164746
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -117,11 +186,10 @@ in
> [...]
> -          ${subvolume.extraConfig}
> -          FSTYPE="${subvolume.fstype}"
> -          SUBVOLUME="${subvolume.subvolume}"
> -        '';
> +        text = lib.strings.concatStringsSep "\n" (filter (x: x != "") [
> +          subvolume.extraConfig
> +          (lib.generators.toKeyValue { inherit mkKeyValue; } (lib.attrsets.filterAttrs (k: v: v != defaultOf k) (removeAttrs subvolume [ "extraConfig" ])))
> +        ]);

This will look nicer once we drop `extraConfig` :+1:
