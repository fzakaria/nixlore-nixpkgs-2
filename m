From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Fri, 06 Oct 2023 08:49:26 +0000
Message-ID: <259224.rc1348432692@nixpkgs.nixlore.dev>
In-Reply-To: <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1348432692
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +        'src/OneDriveGUI.py',
> +      ],
> +    )
> +    EOF
> +  '';
> +
> +  postInstall = ''
> +    mkdir $out/lib/OneDriveGUI && cp -r src/{resources,ui} $out/lib/OneDriveGUI/

Usually it's a better idea to only use link (ln) from the $src, this way you're not duplicating the files and you're leaving Nix the handling task.
