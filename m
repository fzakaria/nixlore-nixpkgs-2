From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] premid: init at 2.3.2
Date: Sun, 22 Aug 2021 16:22:02 +0000
Message-ID: <134316.rc693524989@nixpkgs.nixlore.dev>
In-Reply-To: <134316.rc692868042@nixpkgs.nixlore.dev>
References: <134316@nixpkgs.nixlore.dev> <134316.rc692868042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134316#discussion_r693524989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/premid/default.nix b/pkgs/applications/misc/premid/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    wrapProgram $out/opt/PreMiD/${pname} \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${pname}
> +
> +    ln -s $out/opt/PreMiD/${pname} $out/bin/
> +  '';

With what should this collide?
