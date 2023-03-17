From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 15:33:30 +0000
Message-ID: <221229.rc1140387955@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140387955
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,265 @@
> [...]
> +  RELEASE = true;
> 
> -  nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
> -  buildInputs = [ lame mpv-unwrapped libpulseaudio ];
> +  PROTOC_BINARY = "${protobuf}/bin/protoc";
> +  NODE_BINARY = "${nodejs}/bin/node";
> +  YARN_BINARY = "${offlineYarn}/bin/yarn";
> +  PYTHON_BINARY = "${python39}/bin/python";

Nit: You can probably utilise `lib.getExe` here. I only recently learned about it too and it's pretty handy.
