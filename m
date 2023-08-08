From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: fix cross compilation and add advanced options
Date: Tue, 08 Aug 2023 15:27:43 +0000
Message-ID: <244670.rc1287291920@nixpkgs.nixlore.dev>
In-Reply-To: <244670.patch.e80f51a51493@nixpkgs.nixlore.dev>
References: <244670@nixpkgs.nixlore.dev> <244670.patch.e80f51a51493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244670#discussion_r1287291920
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
> @@ -28,8 +29,50 @@
> [...]
> +, bgpBmp ? true
> +, bgpVnc ? true
> +
> +# OSPF options
> +, ospfApi ? true
>  }:
>  
> +assert snmpSupport -> stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Please add a comment to explain why build has to be able to execute host stuff
