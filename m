From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 24 Apr 2023 08:58:26 +0000
Message-ID: <227914.rc1174986369@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.06e21ebba590@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.06e21ebba590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1174986369
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27360,6 +27360,8 @@ with pkgs;
>  
>    trust-dns = callPackage ../servers/dns/trust-dns { };
>  
> +  trusting-trust = recurseIntoAttrs (callPackage ../os-specific/linux/trusting-trust { });

I don't think we should call it "trusting-trust".  That's the problem we're trying to solve, but it doesn't actually describe what this is.  Something with "bootstrap" in the name would be good.
