From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonixd: package icon and desktop file
Date: Thu, 16 Feb 2023 11:42:41 +0000
Message-ID: <216281.rc1108361988@nixpkgs.nixlore.dev>
In-Reply-To: <216281.patch.4a37a5911b55@nixpkgs.nixlore.dev>
References: <216281@nixpkgs.nixlore.dev> <216281.patch.4a37a5911b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216281#discussion_r1108361988
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonixd/default.nix b/pkgs/applications/audio/sonixd/default.nix
> @@ -3,17 +3,25 @@
> [...]
>    extraInstallCommands = ''
> -    mv $out/bin/sonixd-${version} $out/bin/sonixd
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}
> +
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +
> +    install -m 444 -D ${appimageContents}/${pname}.png \
> +      $out/share/icons/hicolor/1024x1024/apps/${pname}.png

Oh you're right!
