From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 06:05:18 +0000
Message-ID: <221628.rc1176042174@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176042174
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/intune-portal/default.nix b/pkgs/applications/misc/intune-portal/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  buildPhase =
> +    let
> +      libPath = {
> +        intune = lib.makeLibraryPath [ stdenv.cc.cc.lib libuuid xorg.libX11 curlMinimal openssl libsecret webkitgtk libsoup gtk3 atk glib pango sqlite zlib systemd msalsdk-dbusclient ];
> +        pam = lib.makeLibraryPath [ pam ];
> +      };
> +    in
> +    ''

When overriding `buildPhase`, you should also provide `runHook preBuild` and `runHook postBuild`, same for other phases. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md> for more info.
