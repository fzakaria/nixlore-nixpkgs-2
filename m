From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: clean up bin directory
Date: Mon, 04 Oct 2021 08:44:56 +0000
Message-ID: <140442.rc721158558@nixpkgs.nixlore.dev>
In-Reply-To: <140442.patch.746f9e72d8c6@nixpkgs.nixlore.dev>
References: <140442@nixpkgs.nixlore.dev> <140442.patch.746f9e72d8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140442#discussion_r721158558
X-GitHub-Login: SuperSandro2000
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

Please copy the script to bin otherwise a reference to src is always required and can't be garbage collected.
