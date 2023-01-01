From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 12:02:00 +0000
Message-ID: <208483.rc1059742953@nixpkgs.nixlore.dev>
In-Reply-To: <208483.rc1059693072@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.rc1059693072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059742953
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
> @@ -1,31 +1,70 @@
> [...]
> +    inherit urbit-src;
> +    inherit fetchGitHubLFS;
> +  };
> +  softfloat3 = callPackage ./softfloat3.nix {
> +    inherit sources;
> +  };
> +  optionalList = xs: if xs == null then [ ] else xs;
> +  curlUrbit = curlMinimal.override {

Seems a static packaging workaround:
https://github.com/urbit/urbit/pull/4727#issuecomment-813873184

I'll remove it.
