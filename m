From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 2.1.49 -> 2.1.51
Date: Wed, 13 Apr 2022 10:06:17 +0000
Message-ID: <168300.rc849311105@nixpkgs.nixlore.dev>
In-Reply-To: <168300.rc849289766@nixpkgs.nixlore.dev>
References: <168300@nixpkgs.nixlore.dev> <168300.rc849289766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168300#discussion_r849311105
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -46,9 +47,10 @@ in
>  
>  if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
>    name = "anki";
> +  targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
>  
>    runScript = writeShellScript "anki-wrapper.sh" ''
> -    exec ${unpacked}/bin/anki
> +    DISABLE_QT5_COMPAT=1 exec ${unpacked}/bin/anki

I think we might not want to override this behaviour. I don't use KDE but it being QT6 might not interface with the rest of the NixOS desktop which is still QT5 AFAIK.
