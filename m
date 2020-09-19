From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: init at 4.2.2
Date: Sat, 19 Sep 2020 20:36:18 +0000
Message-ID: <98204.rc491517876@nixpkgs.nixlore.dev>
In-Reply-To: <98204.patch.090cc5d6ea54@nixpkgs.nixlore.dev>
References: <98204@nixpkgs.nixlore.dev> <98204.patch.090cc5d6ea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98204#discussion_r491517876
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    makeWrapper ${jetbrains.jdk}/bin/java $out/bin/bluej \
> +      --add-flags "-Djavafx.embed.singleThread=true -Dawt.useSystemAAFontSettings=on -Xmx512M -cp \"$out/share/bluej/bluej.jar:${jetbrains.jdk}/lib/tools.jar\" bluej.Boot"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple integrated development environment for Java";
> +    homepage = "https://www.bluej.org/";
> +    license = licenses.gpl2;

See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md .
