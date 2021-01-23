From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetAsyncPing: skip ping socket tests
Date: Sat, 23 Jan 2021 11:44:39 +0000
Message-ID: <110556.rc563132823@nixpkgs.nixlore.dev>
In-Reply-To: <110556.rc562999916@nixpkgs.nixlore.dev>
References: <110556@nixpkgs.nixlore.dev> <110556.rc562999916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110556#discussion_r563132823
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14876,6 +14876,7 @@ let
>      };
>      propagatedBuildInputs = [ IOAsync Moo NetFrameLayerIPv6 namespaceclean ];
>      buildInputs = [ TestFatal ];
> +    preCheck = "rm -f t/icmp_ps.t t/icmpv6_ps.t"; # ping socket tests fail

Probably not, we can drop it :+1:  thanks!
