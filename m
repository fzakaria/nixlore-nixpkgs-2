From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sun, 16 Jul 2023 14:01:33 +0000
Message-ID: <243533.rc1264690041@nixpkgs.nixlore.dev>
In-Reply-To: <243533.patch.4d0d2601a6e6@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.patch.4d0d2601a6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264690041
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/linux.nix b/pkgs/applications/editors/jetbrains/linux.nix
> @@ -99,7 +103,9 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
>      jdk=${jdk.home}
>      item=${desktopItem}
>  
> -    makeWrapper "$out/$pname/bin/${loName}.sh" "$out/bin/${pname}" \
> +    mv $out/$pname/bin/${loName}.sh $out/$pname/bin/${loName}_wrapped.sh
> +
> +    makeWrapper "$out/$pname/bin/${loName}_wrapped.sh" "$out/$pname/bin/${loName}.sh" \

I think this can be replaced with [`wrapProgram`](https://nixos.org/manual/nixpkgs/unstable/#fun-wrapProgram)
