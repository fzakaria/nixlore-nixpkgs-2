From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetAsyncPing: skip ping socket tests
Date: Sat, 23 Jan 2021 01:53:31 +0000
Message-ID: <110556.rc562999916@nixpkgs.nixlore.dev>
In-Reply-To: <110556.patch.f5db4578bacb@nixpkgs.nixlore.dev>
References: <110556@nixpkgs.nixlore.dev> <110556.patch.f5db4578bacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110556#discussion_r562999916
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -14876,6 +14876,7 @@ let
>      };
>      propagatedBuildInputs = [ IOAsync Moo NetFrameLayerIPv6 namespaceclean ];
>      buildInputs = [ TestFatal ];
> +    preCheck = "rm -f t/icmp_ps.t t/icmpv6_ps.t"; # ping socket tests fail

```suggestion
    preCheck = "rm t/icmp_ps.t t/icmpv6_ps.t"; # ping socket tests fail
```
Sorry, a bit nitpicky but is `-f` needed?
