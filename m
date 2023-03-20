From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slimserver: 7.9.2 -> 8.3.1
Date: Mon, 20 Mar 2023 20:53:12 +0000
Message-ID: <218674.rc1142666091@nixpkgs.nixlore.dev>
In-Reply-To: <218674.rc1142627096@nixpkgs.nixlore.dev>
References: <218674@nixpkgs.nixlore.dev> <218674.rc1142627096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218674#discussion_r1142666091
X-GitHub-Login: jecaro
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

Yes, I have read that issue when trying to package it using the modules shipped with NixOS. I found it super hard to make it works reliably that way.

It is not necessary to add a comment here as it is the way slimserver is packaged in other distros anyway (I've checked the ubuntu package and the archlinux AUR). So we just follow the recommended way to package it basically. Also, the change is clearly stated in the body of the commit message. So it'll be easily found by anybody digging into git history.
