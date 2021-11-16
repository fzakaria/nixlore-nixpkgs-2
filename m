From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jboss-mysql-jdbc: remove build.sh
Date: Tue, 16 Nov 2021 15:56:41 +0000
Message-ID: <146253.rc750420126@nixpkgs.nixlore.dev>
In-Reply-To: <146253.rc750397300@nixpkgs.nixlore.dev>
References: <146253@nixpkgs.nixlore.dev> <146253.rc750397300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146253#discussion_r750420126
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/jboss/jdbc/mysql/default.nix b/pkgs/servers/http/jboss/jdbc/mysql/default.nix
> @@ -2,11 +2,18 @@
> [...]
> +    mkdir -p $out/server/default/lib
> +    ln -s $mysql_jdbc/share/java/mysql-connector-java.jar $out/server/default/lib/mysql-connector-java.jar
> +
> +    runHook postInstall
> +  '';
>  
>    meta = {
>      platforms = lib.platforms.unix;

should it inherit homepage?
should a string be appended before the description?
