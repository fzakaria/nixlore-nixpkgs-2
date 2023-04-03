From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: add commandLineArgs to package arguments
Date: Mon, 03 Apr 2023 14:21:20 +0000
Message-ID: <224124.rc1156035127@nixpkgs.nixlore.dev>
In-Reply-To: <224124.patch.052d58934700@nixpkgs.nixlore.dev>
References: <224124@nixpkgs.nixlore.dev> <224124.patch.052d58934700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224124#discussion_r1156035127
X-GitHub-Login: Atemu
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

```suggestion
      exec ${unpacked}/bin/anki ${lib.strings.escapeShellArgs commandLineArgs}
```
