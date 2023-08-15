From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Tue, 15 Aug 2023 19:54:21 +0000
Message-ID: <247909.rc1295047480@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1295047480
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/ragnarwm/default.nix b/pkgs/applications/window-managers/ragnarwm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  lib.optionalString (conf != null) "cp ${configFile} config.h";
> +
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
> +
> +  meta = with lib; {
> +    homepage = "https://ragnar-website.vercel.app";
> +    description = "Minimal, flexible & user-friendly X tiling window manager";
> +    license = licenses.gpl3;

The ambiguous `gpl3` attribute is sorta-outdated, we prefer clarifying if it's `gpl3Only` (without the "or (at your option) any later version" bit) or `gpl3Plus` (with it).

[The license text](https://github.com/cococry/Ragnar/blob/4b485b78fefb7539b17b1115b3f75eb0c481ea55/LICENSE#L625-L632) expects the developer to include the GPL notice at the start of their code files. If the aforementioned line is included in these, then [the license says](https://github.com/cococry/Ragnar/blob/4b485b78fefb7539b17b1115b3f75eb0c481ea55/LICENSE#L570-L577) that code may be "upgraded" to any later GPL version.

Can you please ask upstream to clarify this? Preferably by doing what the license requests & including the notice in their code, the inclusion of that line will express if this should be changed to `gpl3Only` or `gpl3Plus`.
