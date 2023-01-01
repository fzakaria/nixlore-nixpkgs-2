From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 00:59:15 +0000
Message-ID: <208483.rc1059693034@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
> @@ -1,31 +1,70 @@
> [...]
> +  ivory-header = callPackage ./ivory-header.nix {
> +    inherit urbit-src;
> +    inherit fetchGitHubLFS;
> +  };
> +  softfloat3 = callPackage ./softfloat3.nix {
> +    inherit sources;
> +  };
> +  optionalList = xs: if xs == null then [ ] else xs;

This is lib.optionals
