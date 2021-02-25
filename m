From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: refactor to build using app.asar
Date: Thu, 25 Feb 2021 10:24:16 +0000
Message-ID: <114322.rc582715815@nixpkgs.nixlore.dev>
In-Reply-To: <114322.rc582695147@nixpkgs.nixlore.dev>
References: <114322@nixpkgs.nixlore.dev> <114322.rc582695147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114322#discussion_r582715815
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -34,23 +34,23 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin
>  
>      makeWrapper ${electron}/bin/electron $out/bin/obsidian \
> -      --add-flags $out/share/electron/obsidian.asar
> +      --add-flags $out/share/electron/app.asar

One more thing: since we're now extracting multiple files, they might not belong under `$out/share/electron` but to a separate `obsidian` dir.
