From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:34:27 +0000
Message-ID: <148006.rc759190666@nixpkgs.nixlore.dev>
In-Reply-To: <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r759190666
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -1,9 +1,28 @@
> [...]
> +      --update "/repository/properties/property[@name='p2.timestamp']/@value" \
> +      --value "0" \
> +      artifacts.xml content.xml
> +    touch artifacts.xml content.xml -t '197001010100'
> +    zip -X - artifacts.xml > "${outDir}/artifacts.jar"
> +    zip -X - content.xml > "${outDir}/content.jar"
> +    popd
> +  '';

This feels a bit ad hoc.

Both these jars just contain a single xml file, and the xml files contain an attribute with a timestamp, so we:
- extract
- zero the xml timestamp with xmlstarlet
- clear file timestamps
- rezip

Is there a cleaner way to do any of this? Existing utilities in nixpkgs to help?
