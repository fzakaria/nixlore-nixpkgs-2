From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add virtualHosts.<name>.listenAddresses option
Date: Mon, 16 Aug 2021 17:38:45 +0000
Message-ID: <134008.rc689731944@nixpkgs.nixlore.dev>
In-Reply-To: <134008.rc688988102@nixpkgs.nixlore.dev>
References: <134008@nixpkgs.nixlore.dev> <134008.rc688988102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134008#discussion_r689731944
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
> @@ -47,10 +47,27 @@ in
> [...]
> +      type = with types; listOf str;
> +
> +      description = ''
> +        Listen addresses for this virtual host.
> +        Compared to <literal>listen</literal> this only sets the addreses
> +        and the ports are choosen automatically.
>        '';
> +      default = [];

I actually had a branch that did some cleanup like this, but never ended up pushing it... With this PR I was going for as much copy/paste of #131962 as possible, but you're right, better is better :smile: I'll take a look at that.
