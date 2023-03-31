From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: add commandLineArgs to package arguments
Date: Fri, 31 Mar 2023 20:43:46 +0000
Message-ID: <224124.rc1154879655@nixpkgs.nixlore.dev>
In-Reply-To: <224124.rc1154868529@nixpkgs.nixlore.dev>
References: <224124@nixpkgs.nixlore.dev> <224124.rc1154868529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224124#discussion_r1154879655
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -57,7 +57,7 @@ let
>      targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
>  
>      runScript = writeShellScript "anki-wrapper.sh" ''
> -      exec ${unpacked}/bin/anki
> +      exec ${unpacked}/bin/anki ${ lib.strings.escapeShellArgs commandLineArgs }

That does already work for some reason, though from what I understand, permanent additions via `override` nor `overrideAttrs` are possible.

The OP mentioned in a chat that the have seen some similar technique for some other FHSenv based packages and I encouraged them to do a PR.
