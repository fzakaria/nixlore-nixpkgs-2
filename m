From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: add SDL and headless
Date: Mon, 15 Aug 2022 23:31:58 +0000
Message-ID: <186441.rc946220178@nixpkgs.nixlore.dev>
In-Reply-To: <186441.rc945363871@nixpkgs.nixlore.dev>
References: <186441@nixpkgs.nixlore.dev> <186441.rc945363871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186441#discussion_r946220178
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ppsspp/default.nix b/pkgs/applications/emulators/ppsspp/default.nix
> @@ -3,76 +3,119 @@
> [...]
> +    })];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/share/{applications,ppsspp}
> +    '' + (if enableQt then ''
> +      install -Dm555 PPSSPPQt $out/bin/ppsspp
> +      wrapProgram $out/bin/ppsspp \

Ugly as hell.
