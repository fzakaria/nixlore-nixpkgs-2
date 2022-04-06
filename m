From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: Switch to the new Quarkus version of Keycloak
Date: Wed, 06 Apr 2022 13:59:54 +0000
Message-ID: <167378.rc843987353@nixpkgs.nixlore.dev>
In-Reply-To: <167378.rc843259847@nixpkgs.nixlore.dev>
References: <167378@nixpkgs.nixlore.dev> <167378.rc843259847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167378#discussion_r843987353
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -1,73 +1,75 @@
> [...]
> +    substituteInPlace $out/bin/kc.sh --replace '-Dkc.home.dir=$DIRNAME/../' '-Dkc.home.dir=$KC_HOME_DIR'
> +    substituteInPlace $out/bin/kc.sh --replace '-Djboss.server.config.dir=$DIRNAME/../conf' '-Djboss.server.config.dir=$KC_CONF_DIR'
> 
> -    for script in add-user-keycloak.sh add-user.sh domain.sh elytron-tool.sh jboss-cli.sh jconsole.sh jdr.sh standalone.sh wsconsume.sh wsprovide.sh; do
> -      wrapProgram $out/bin/$script --set JAVA_HOME ${jre}
> +    for script in $(find $out/bin -type f -executable); do
> +      wrapProgram "$script" --set JAVA_HOME ${jre} --prefix PATH : ${jre}/bin
>      done

Yeah, that's true - I'll move this to the fixup phase.
