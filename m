From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sat, 08 Oct 2022 04:48:22 +0000
Message-ID: <190105.rc990589227@nixpkgs.nixlore.dev>
In-Reply-To: <190105.rc990560183@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.rc990560183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990589227
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,108 @@
> [...]
> +      { name = "contrib"; path = "${src}/contrib"; }
> +    ];
> +  libcxxUnified = symlinkJoin {
> +    inherit (libcxx) name;
> +    paths = [ libcxx libcxxabi ];
> +  };
> +
> +  version = "2022.1.2305383";

It's used further down to determine the path of the `p4api` directory, so I can call `mkDerivation` without using `rec`. If using `rec` is OK with you I can of course just put it directly in there.
