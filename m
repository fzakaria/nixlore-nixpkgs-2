From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Tue, 10 Oct 2023 08:43:16 +0000
Message-ID: <259224.rc1351875978@nixpkgs.nixlore.dev>
In-Reply-To: <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1351875978
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    )
> +    EOF
> +  '';
> +
> +  postInstall = ''
> +    ln -s $src/src/{resources,ui} $out/bin/
> +    install -Dm644 src/resources/images/OneDriveGUI.png "$out/share/icons/hicolor/48x48/apps/OneDriveGUI.png"
> +    mv -v $out/bin/OneDriveGUI.py $out/bin/onedrivegui

If upstream uses `OneDriveGUI.py` as the executable name, I suggest you leave it as-is and then do a symlink
