From: "jnweiger" <jnweiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 30 Jun 2023 20:24:27 +0000
Message-ID: <239349.rc1248258237@nixpkgs.nixlore.dev>
In-Reply-To: <239349.rc1239717231@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.rc1239717231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1248258237
X-GitHub-Login: jnweiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/inkscape/extensions/" "$out $pythonPath"
> +  '';
> +
> +  meta = with lib; {
> +    description = "An extension to drive Silhouette vinyl cutters (e.g. Cameo, Portrait, Curio series) from within inkscape.";
> +    homepage = "https://github.com/fablabnbg/inkscape-silhouette";
> +    license = licenses.gpl2;

The code is effectively GPLv2 only.

- setup.py:license='GPL-2.0',
- silhouette/Graphtec.py:# Distribute under GPLv2 or ask.
- misc/test_drive.py:# (c) 2013 jnweiger@gmail.com, distribute under GPL-2.0
- silhouette/convert2dashes.py: [GPL] either version 2 of the License, or (at your option) any later version.
- sendto_silhouette.py:# (C) 2013 jw@suse.de. Licensed under CC-BY-SA-3.0 or GPL-2.0 at your choice.
- silhouette-udev-notify.sh:# (c) 2013, jw@suse.de - All rights reserved. Distribute under GPL-2.0


While the main file sendto_silhouette.py is under a dual license we need to find what applies to the entire package. CC BY-SA-3.0 is not mentioned anywhere else, so we have at least 3 files that only allow GPLv2.

Regarding the hint in Graphtec.y: "Distribute under GPLv2 or ask." - I probably won't object to allow "GPLv2 or later", if someone asks for it.
But: by now the code base has contributions from many different authors, so my vote is insufficient.

I understand that the text of GPLv2 itself contains the suggestion to use it as "or later" https://github.com/fablabnbg/inkscape-silhouette/blob/main/LICENSE#L299
But this package did not follow that suggestion.
