From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: init at 0.9.58
Date: Mon, 13 Jul 2020 14:37:19 +0000
Message-ID: <93029.rc453696995@nixpkgs.nixlore.dev>
In-Reply-To: <93029.rc453389187@nixpkgs.nixlore.dev>
References: <93029@nixpkgs.nixlore.dev> <93029.rc453389187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93029#discussion_r453696995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gammy/default.nix b/pkgs/tools/misc/gammy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ qmake wrapQtAppsHook ];
> +
> +  buildInputs = [ libXxf86vm ];
> +
> +  installPhase = ''
> +    install gammy -Dt $out/bin/

Alternately, it would be nice to open an issue upstream asking to have the qmake file install the executable into prefix and add a comment linking there so that we know when to remove this line.
