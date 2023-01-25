From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Wed, 25 Jan 2023 07:05:03 +0000
Message-ID: <187303.rc1086265689@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1086248998@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1086248998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1086265689
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +        --prefix PATH : "${lib.makeBinPath [ argyllcms ]}" \
> +        --prefix PYTHONPATH : "$PYTHONPATH" \
> +        --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "DisplayCAL Modernization Project (Migrated to Python 3)";

That's a reasonable point. DisplayCAL is a long-established name in the space it exists, so the migration of it just referencing it by name make sense in the context, but I can certainly see how a more generic name is better suited for users unfamiliar with the project--especially since if you search by name DisplayCAL should already show up.
