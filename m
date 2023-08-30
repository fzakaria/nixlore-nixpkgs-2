From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 30 Aug 2023 10:40:32 +0000
Message-ID: <251015.rc1310066085@nixpkgs.nixlore.dev>
In-Reply-To: <251015.rc1309832088@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.rc1309832088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1310066085
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    for size in 16 24 32 48 64 128; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      convert -resize "$size"x"$size" src/main/resources/Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/quark-goldleaf.png
> +    done;
> +
> +    makeWrapper ${jdk'}/bin/java $out/bin/quark-goldleaf \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \

The file select dialog can't function without having access to some gsetting schemas (I think).
wrapGAppsHook should have (and did) take care of that, but I didn't want to wrap the program twice, which led to me using dontWrapGApps. However, this way, the default gsettings schemas weren't being added to the wrapper (gtk3 and gsettings-desktop-schemas). There's a section in the nixpkgs manual talking about how to make it auto-detect the schemas from buildInputs, but it wasn't working.

What I am doing here is what the schema detection was supposed to be doing, but manually adding the schema.

I saw an issue about not being able to open the file selector in ns-usbloader as well, but I haven't got to reporting it yet.
