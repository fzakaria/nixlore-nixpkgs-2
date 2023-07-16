From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sun, 16 Jul 2023 15:13:22 +0000
Message-ID: <243533.rc1264700254@nixpkgs.nixlore.dev>
In-Reply-To: <243533.rc1264690041@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.rc1264690041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264700254
X-GitHub-Login: tymscar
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

I didn't know about wrapProgram. That's very useful! I learned a lot during this PR! Thank you!
