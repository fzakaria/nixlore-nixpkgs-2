From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: clean up bin directory
Date: Mon, 04 Oct 2021 15:23:59 +0000
Message-ID: <140442.rc721472651@nixpkgs.nixlore.dev>
In-Reply-To: <140442.rc721158558@nixpkgs.nixlore.dev>
References: <140442@nixpkgs.nixlore.dev> <140442.rc721158558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140442#discussion_r721472651
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
> @@ -11,11 +11,12 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ makeWrapper ];
> +
>    installPhase = ''
>      runHook preInstall
>      mkdir -p $out/bin
> -    cp --recursive ./* $out/bin
> -    cp ./.searchsploit_rc $out/bin
> +    makeWrapper ${src}/searchsploit $out/bin/searchsploit

The entire src is required, as the script depends on other files from $src being in the same directory as itself. Should I just copy the entire $src to $out/share/exploitdb and wrap that instead?
