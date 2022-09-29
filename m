From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape-extensions.living_hinge: init at unstable-2020-01-21
Date: Thu, 29 Sep 2022 07:29:05 +0000
Message-ID: <193431.rc983162497@nixpkgs.nixlore.dev>
In-Reply-To: <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
References: <193431@nixpkgs.nixlore.dev> <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193431#discussion_r983162497
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -8,6 +8,38 @@
> [...]
> +      mkdir -p "$out/share/inkscape/extensions"
> +      cp -p *.inx *.py "$out/share/inkscape/extensions/"
> +      find "$out/share/inkscape/extensions/" -name "*.py" -exec chmod +x {} \;
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {

Maybe good to mark it 'broken' since it doesn't work with the inkscape in this nixpkgs, and document how to run it with an older inkscape?

It would be nice to track inkscape 1.2 support in an upstream issue, perhaps at https://github.com/drphonon/Inkscape_LivingHinge ?
