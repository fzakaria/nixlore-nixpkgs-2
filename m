From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Tue, 10 Oct 2023 14:30:17 +0000
Message-ID: <259224.rc1352622022@nixpkgs.nixlore.dev>
In-Reply-To: <259224.rc1351869282@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.rc1351869282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1352622022
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +        'src/OneDriveGUI.py',
> +      ],
> +    )
> +    EOF
> +  '';
> +
> +  postInstall = ''
> +    ln -s $src/src/{resources,ui} $out/bin/

Or perhaps:

    mkdir $out/lib/OneDriveGUI && cp -r $src/src/{resources,ui} $out/lib/OneDriveGUI
    ln -s $out/lib/OneDriveGUI/{resources,ui} $out/bin
