From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slimserver: 7.9.2 -> 8.3.1
Date: Mon, 20 Mar 2023 20:10:19 +0000
Message-ID: <218674.rc1142627096@nixpkgs.nixlore.dev>
In-Reply-To: <218674.patch.196a95c01eac@nixpkgs.nixlore.dev>
References: <218674@nixpkgs.nixlore.dev> <218674.patch.196a95c01eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218674#discussion_r1142627096
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
> @@ -1,105 +1,43 @@
> [...]
> -    perlPackages.URIFind
> -    perlPackages.UUIDTiny
> -    perlPackages.XMLParser
> -    perlPackages.XMLSimple
> -    perlPackages.YAMLLibYAML
> -  ];
>  
> +  buildInputs = [ perl534Packages.IOSocketSSL ];

Maybe it makes sense to add a comment that we use the bundled CPAN libraries from slimserver?

See also https://github.com/Logitech/slimserver/issues/138
