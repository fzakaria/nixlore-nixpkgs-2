From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Tue, 29 Nov 2022 17:26:50 +0000
Message-ID: <203433.rc1035052819@nixpkgs.nixlore.dev>
In-Reply-To: <203433.rc1034195379@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.rc1034195379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1035052819
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/media-types/default.nix b/pkgs/data/misc/media-types/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mkdir -p  $out/etc/nginx
> +    echo "types {" > $out/etc/nginx/nginx-mime.types
> +    cat $out/etc/mime.types | sed -e '/^#.*/d' -e '/^$/d' -e 's/.*/\ \ &;/' -ne '/[^[:space:]][[:space:]]\{1,\}[^[:space:]]/p' >> $out/etc/nginx/nginx-mime.types
> +    echo "}" >> $out/etc/nginx/nginx-mime.types
> +
> +    # Remove duplicate mime-types extensions
> +    sed -i $out/etc/nginx/nginx-mime.types \
> +      -e 's/application\/x-maker\t\t\t\tfrm maker frame fm fb book fbdoc/application\/x-maker\t\t\t\tmaker frame fb book fbdoc/g' \

@SuperSandro2000 allow this variant?:
```
    sed -i $out/etc/nginx/nginx-mime.types \
      -e 's/application\/x-maker\t.*/application\/x-maker\t\t\t\tmaker frame fb book fbdoc;/g' \
      -e 's/application\/x-qgis\t.*/application\/x-qgis\t\t\t\tqgs;/g' \
      -e 's/application\/x-scilab\t.*/application\/x-scilab\t\t\t\tsci;/g' \
      -e 's/audio\/AMR\t.*/audio\/AMR\t\t\t\t\tamr;/g' \
      -e 's/audio\/AMR-WB\t.*/audio\/AMR-WB\t\t\t\t\tawb;/g' \
      -e 's/audio\/EVRC-QCP\t.*/audio\/EVRC-QCP\t\t\t\tqcp;/g' \
      -e '/chemical\/x-chemdraw\t.*/d' \
      -e '/chemical\/x-cif\t.*/d' \
      -e '/chemical\/x-cml\t.*/d' \
      -e 's/chemical\/x-mdl-sdfile\t.*/chemical\/x-mdl-sdfile\t\t\tsd;/g' \
      -e 's/chemical\/x-mopac-input\t.*/chemical\/x-mopac-input\t\t\tmop mopcrt zmt;/g' \
      -e 's/chemical\/x-ncbi-asn1-binary\t.*/chemical\/x-ncbi-asn1-binary\t\t\tval;/g' \
      -e '/chemical\/x-ncbi-asn1-spec\t.*/d' \
      -e '/chemical\/x-pdb\t.*/d' \
      -e 's/image\/vnd.globalgraphics.pgb\t.*/image\/vnd.globalgraphics.pgb\t\t\tpgb;/g' \
      -e '/image\/x-corelphotopaint\t.*/d' \
      -e '/image\/x-jg\t.*/d' \
      -e '/audio\/x-gsm\t.*/d' \
      -e '/text\/x-csh\t.*/d' \
      -e '/text\/x-sh\t.*/d' \
      -e 's/text\/x-tcl\t.*/text\/x-tcl\t\t\t\t\ttk;/g'

```
