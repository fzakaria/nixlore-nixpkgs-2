From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 14:21:48 +0000
Message-ID: <141650.rc743703772@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc742955929@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc742955929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743703772
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +            "--content '${cfg.contentDir}'"
> +            "--certs ${cfg.certificatesDir}"
> +            addresses
> +            (optionalString (cfg.hostnames != []) hostnames)
> +            (optionalString (cfg.language != null) "--lang '${cfg.language}'")
> +            (optionalString cfg.onlyTls_1_3 "--only-tls13")
> +            cfg.extraCommandLine
> +          ])}";

oh, we may have been unclear in the initial comment. apologies.

the `script` attribute does not go into `serviceConfig`, putting it there will indeed not work. `script` is an attribute at the same level as `serviceConfig`, ie it should be like
```
systemd.services.agate = {
  description = "Agate";
  script = #...
```

putting the script there has the test succeed for us.
