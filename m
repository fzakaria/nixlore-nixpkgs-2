From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagination: init at 3.6
Date: Sun, 13 Jun 2021 09:53:01 +0000
Message-ID: <126728.rc650500222@nixpkgs.nixlore.dev>
In-Reply-To: <126728.rc650478344@nixpkgs.nixlore.dev>
References: <126728@nixpkgs.nixlore.dev> <126728.rc650478344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126728#discussion_r650500222
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/imagination/default.nix b/pkgs/applications/video/imagination/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    substituteInPlace src/main-window.c --replace \
> +      'gtk_icon_theme_load_icon(icon_theme,"sound", 20, 0, NULL)' \
> +      'gtk_icon_theme_load_icon(icon_theme,"audio-x-generic", 20, 0, NULL)'
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +       --prefix PATH : "${lib.makeBinPath [ ffmpeg-full sox ]}"

it's the correct way to add runtime dependencies.
ffmpeg and sox are buildInputs, not nativeBuildInputs by the way.
