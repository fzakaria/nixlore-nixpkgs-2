From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] premid: init at 2.3.2
Date: Mon, 16 Aug 2021 13:17:43 +0000
Message-ID: <134316.rc689529193@nixpkgs.nixlore.dev>
In-Reply-To: <134316.patch.b03feaf837b6@nixpkgs.nixlore.dev>
References: <134316@nixpkgs.nixlore.dev> <134316.patch.b03feaf837b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134316#discussion_r689529193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/premid/default.nix b/pkgs/applications/misc/premid/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    wrapProgram $out/opt/${name}/${pname} \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${pname}
> +
> +    ln -s $out/opt/${name}/${pname} $out/bin/
> +    ln -s $out/opt/${name}/assets/appIcon.png $out/share/pixmaps/${pname}.png

Please don't subsitute more than necessary.
