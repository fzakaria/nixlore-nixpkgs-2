From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] neo4j: 3.5.14 -> 4.3.3
Date: Wed, 01 Sep 2021 00:11:29 +0000
Message-ID: <136300.rc699753417@nixpkgs.nixlore.dev>
In-Reply-To: <136300.patch.690117e47e16@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev> <136300.patch.690117e47e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300#discussion_r699753417
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/neo4j.nix b/nixos/tests/neo4j.nix
> @@ -2,19 +2,25 @@ import ./make-test-python.nix {
> [...]
>  
>        {
> +	virtualisation.memorySize = 4096;
> +	virtualisation.diskSize = 1024;
> +
>          services.neo4j.enable = true;
> +        # require tls certs to be available
> +        services.neo4j.https.enable = false;

I wonder why those default to true.
Most services i know about always expose only http by default. https is usually taken care of by a reverse proxy.
