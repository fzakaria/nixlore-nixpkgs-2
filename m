From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Sun, 19 Feb 2023 18:22:27 +0000
Message-ID: <187303.rc1111297113@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1111262233@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1111262233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1111297113
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    done
> +  '';
> +
> +  makeWrapperArgs = [
> +    "--suffix PATH : ${lib.getBin ffmpeg}"
> +    "--prefix PATH : ${lib.makeBinPath [ argyllcms ]}"
> +    "--prefix PYTHONPATH : $PYTHONPATH"
> +    "--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"

Doesn't seem to be the case. It complains about missing schemas and crashes when trying to open file browser.
