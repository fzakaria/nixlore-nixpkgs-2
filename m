From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Sat, 20 Mar 2021 17:53:09 +0000
Message-ID: <108092.rc598140205@nixpkgs.nixlore.dev>
In-Reply-To: <108092.rc597527349@nixpkgs.nixlore.dev>
References: <108092@nixpkgs.nixlore.dev> <108092.rc597527349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108092#discussion_r598140205
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +    makeWrapper $out/share/${pname}/${pname}.sh $out/bin/${pname} \
> +      --set FREEPLANE_BASE_DIR $out/share/${pname} \
> +      --set JAVA_HOME ${jdk11} \
> +      --prefix PATH : ${lib.makeBinPath [ jdk11 which ]}
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {

Addressed in c1f3e25adae20d5deb6c735148da1471c22a725d
