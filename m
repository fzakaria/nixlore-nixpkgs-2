From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add virtualHosts.<name>.listenAddresses option
Date: Mon, 16 Aug 2021 17:37:39 +0000
Message-ID: <134008.rc689731313@nixpkgs.nixlore.dev>
In-Reply-To: <134008.rc688988422@nixpkgs.nixlore.dev>
References: <134008@nixpkgs.nixlore.dev> <134008.rc688988422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134008#discussion_r689731313
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
> @@ -47,10 +47,27 @@ in
> [...]
> +          If you only want to set the addresses manually and not the ports, take a look at <literal>listenAddresses</literal>.
> +        </para>
> +        </note>
> +      '';
> +    };
> +
> +    listenAddresses = mkOption {
> +      type = with types; listOf str;

Awesome! I think I recall seeing `nonEmptyListOf` being introduced, but completely forgot about it. Much appreciated.
