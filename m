From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mame-tools: init at 0.249
Date: Wed, 09 Nov 2022 18:46:40 +0000
Message-ID: <200300.rc1018298472@nixpkgs.nixlore.dev>
In-Reply-To: <200300.patch.b89efbd9a45a@nixpkgs.nixlore.dev>
References: <200300@nixpkgs.nixlore.dev> <200300.patch.b89efbd9a45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200300#discussion_r1018298472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -138,21 +140,32 @@ stdenv.mkDerivation rec {
> [...]
> +    mv $tools/bin/{,mame-}split
> +
>      runHook postInstall
>    '';
>  
> +  postFixup = ''
> +    mkdir -p $tools/share/man
> +    mv {$out,$tools}/share/man/man1

Absolutely all manuals are from `$tools`? 
(Or it was solved before this line?)
