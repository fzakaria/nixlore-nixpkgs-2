From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: init at 1.3.8.6
Date: Wed, 14 Jun 2023 02:02:38 +0000
Message-ID: <237197.rc1228886099@nixpkgs.nixlore.dev>
In-Reply-To: <237197.rc1225950198@nixpkgs.nixlore.dev>
References: <237197@nixpkgs.nixlore.dev> <237197.rc1225950198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237197#discussion_r1228886099
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/easyabc
> +    mv * $out/share/easyabc
> +
> +    sed -i '46 i\lib_locations = ["${fluidsynth}/lib/libfluidsynth.so"]' $out/share/easyabc/fluidsynth.py
> +    sed -i '3962 i\        default_soundfont_path = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"' $out/share/easyabc/easy_abc.py
> +    sed -i '8371 i\            settings["gs_path"] = "${ghostscript}/bin/gs"' $out/share/easyabc/easy_abc.py

These magic numbers in those sed commands are too magical.

A patch file is better because if the upstream somehow modifies the file you are `sed`ing, sed will not warn you about this, generating heisenbugs.

About interpolation, you can use `substituteAll`, that substitutes `@pattern@` templates.
You can look at the code at `pkgs/shells/zsh/zsh-powerlevel10k/` as an example.

https://github.com/NixOS/nixpkgs/blob/515819f138530305a60faf15c912a640da984b89/pkgs/shells/zsh/zsh-powerlevel10k/default.nix#L34-L39

https://github.com/NixOS/nixpkgs/blob/515819f138530305a60faf15c912a640da984b89/pkgs/shells/zsh/zsh-powerlevel10k/gitstatusd.patch#L9-L10
