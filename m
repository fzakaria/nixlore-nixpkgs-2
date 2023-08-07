From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GlamorousToolkit package
Date: Mon, 07 Aug 2023 09:20:37 +0000
Message-ID: <240139.rc1285606849@nixpkgs.nixlore.dev>
In-Reply-To: <240139.patch.9c17ca6d8a56@nixpkgs.nixlore.dev>
References: <240139@nixpkgs.nixlore.dev> <240139.patch.9c17ca6d8a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240139#discussion_r1285606849
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glamoroustoolkit/GlamorousToolkit-GetImage b/pkgs/development/tools/glamoroustoolkit/GlamorousToolkit-GetImage
> @@ -0,0 +1,25 @@
> [...]
> +GTVERSION=$(curl -s https://api.github.com/repos/feenkcom/gtoolkit/releases/latest 2>/dev/null | grep tag_name | cut -d '"' -f 4)
> +if [ -z "$GTVERSION" ]
> +then
> +	echo "Failed to get Gt Version string, exiting..."
> +	exit 1
> +fi
> +
> +wget -q --show-progress \

Well, you are already using curl to download page info and discover what image to download next.
Why not to use it again here instead of wget?
