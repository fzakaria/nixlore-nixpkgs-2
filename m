From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: init at 1.3.8.6
Date: Mon, 12 Jun 2023 07:51:34 +0000
Message-ID: <237197.rc1226230635@nixpkgs.nixlore.dev>
In-Reply-To: <237197.rc1225950219@nixpkgs.nixlore.dev>
References: <237197@nixpkgs.nixlore.dev> <237197.rc1225950219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237197#discussion_r1226230635
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out/share/easyabc
> +    mv * $out/share/easyabc
> +
> +    sed -i '46 i\lib_locations = ["${fluidsynth}/lib/libfluidsynth.so"]' $out/share/easyabc/fluidsynth.py
> +    sed -i '3962 i\        default_soundfont_path = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"' $out/share/easyabc/easy_abc.py
> +    sed -i '8371 i\            settings["gs_path"] = "${ghostscript}/bin/gs"' $out/share/easyabc/easy_abc.py
> +
> +    ln -s ${abcmidi}/bin/abc2midi $out/share/easyabc/bin/abc2midi

That's how EasyABC wants things. See https://github.com/jwdj/EasyABC/blob/master/bin/readme.txt
