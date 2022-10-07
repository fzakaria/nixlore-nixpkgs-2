From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki-bin: fix SSL errors in certain addons
Date: Fri, 07 Oct 2022 01:35:52 +0000
Message-ID: <194335.rc989603506@nixpkgs.nixlore.dev>
In-Reply-To: <194335.rc986495147@nixpkgs.nixlore.dev>
References: <194335@nixpkgs.nixlore.dev> <194335.rc986495147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194335#discussion_r989603506
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -58,6 +58,7 @@ if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
>    targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
>  
>    runScript = writeShellScript "anki-wrapper.sh" ''
> +    export SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt

Pushed a change that sets it if unset. That seems like a pretty good middle ground.
