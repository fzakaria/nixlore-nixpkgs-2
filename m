From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 08 Sep 2021 00:12:38 +0000
Message-ID: <136998.rc703932535@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r703932535
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # create icons
> +  for size in 16 32 48 64 72 96 128 192 512 1024; do
> +    mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +    convert -resize "$size"x"$size" \
> +      ${icon} \
> +      $out/share/icons/hicolor/"$size"x"$size"/apps/jdownloader.png
> +  done

Nit: will be nice to add more indent here.
```suggestion
    mkdir -pv $out/bin $out/share/applications
    cp ${src} $out/bin/JDownloader.jar
    cp ${wrapper} "$out/bin/jdownloader.sh"
    cp "${jddesktop}/share/applications/JDownloader 2.desktop" "$out/share/applications/JDownloader 2.desktop"

    # create icons
    for size in 16 32 48 64 72 96 128 192 512 1024; do
      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
      convert -resize "$size"x"$size" \
        ${icon} \
        $out/share/icons/hicolor/"$size"x"$size"/apps/jdownloader.png
    done
```
