From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/jenkins: add `withCli` option
Date: Wed, 05 May 2021 08:38:59 +0000
Message-ID: <121756.rc626379398@nixpkgs.nixlore.dev>
In-Reply-To: <121756.patch.28c0fd1518f5@nixpkgs.nixlore.dev>
References: <121756@nixpkgs.nixlore.dev> <121756.patch.28c0fd1518f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121756#discussion_r626379398
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
> @@ -215,10 +230,23 @@ in {
> [...]
> -      '';
> +      '' + (lib.optionalString (cfg.withCli) ''
> +
> +        ${pkgs.curl.bin}/bin/curl -L -s ${jenkinsUrl}/jnlpJars/jenkins-cli.jar -o ${cfg.home}/jenkins-cli.jar
> +
> +        cat << __EOF__ > ${cfg.home}/jenkins-cli.sh
> +        #!${pkgs.bash}/bin/bash
> +        ${pkgs.jdk11}/bin/java -jar ${cfg.home}/jenkins-cli.jar -s ${jenkinsUrl} \$@

```suggestion
        #!/bin/sh
        exec ${pkgs.jdk11}/bin/java -jar ${cfg.home}/jenkins-cli.jar -s ${jenkinsUrl} "\$@"
```

I dont think you need `bash` for this. Also the `$@` should better be quoted. I haven't tested it.
