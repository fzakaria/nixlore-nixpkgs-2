From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 23 Jun 2023 11:40:17 +0000
Message-ID: <239349.rc1239716135@nixpkgs.nixlore.dev>
In-Reply-To: <239349.patch.3fffe22f0fd2@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.patch.3fffe22f0fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1239716135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/share/inkscape/extensions
> +    make install DESTDIR=$out PREFIX=
> +    # Unmark read_dump.py as executable so wrapPythonProgramsIn won't turn it into a shell script (thereby making it impossible to import as a Python module).
> +    chmod -x $out/share/inkscape/extensions/silhouette/read_dump.py
> +    cp ${launch-sendto_silhouette} $out/share/inkscape/extensions/sendto_silhouette.sh
> +    cp ${launch-silhouette_multi} $out/share/inkscape/extensions/silhouette_multi.sh

Might be cleaner to move these to `postInstall` if needed.
