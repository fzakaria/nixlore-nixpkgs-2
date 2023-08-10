From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: fix cross compilation and add advanced options
Date: Thu, 10 Aug 2023 09:27:33 +0000
Message-ID: <244670.rc1289834658@nixpkgs.nixlore.dev>
In-Reply-To: <244670.rc1287291920@nixpkgs.nixlore.dev>
References: <244670@nixpkgs.nixlore.dev> <244670.rc1287291920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244670#discussion_r1289834658
X-GitHub-Login: thillux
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

I added a comment and moved the check from the assertion to the default parameters in combination with a warning.
