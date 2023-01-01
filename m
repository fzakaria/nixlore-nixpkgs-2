From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 11:53:10 +0000
Message-ID: <208483.rc1059742037@nixpkgs.nixlore.dev>
In-Reply-To: <208483.rc1059693196@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.rc1059693196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059742037
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
> @@ -1,31 +1,70 @@
> [...]
> +    ldapSupport = false;
> +    brotliSupport = false;
> +  };
> +  h2o = pkgs.h2o.overrideAttrs (_attrs: {
> +    version = sources.h2o.rev;
> +    src = sources.h2o;
> +    outputs = [ "out" "dev" "lib" ];
> +    meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;

Ok, I've checked and h2o stable (2.2.6) is required at the moment. I could try updating lib upstream, but it will be hard to get accepted due to the beta status of version 2.3.0. Would it make sense to have both versions in `nixpkgs`?
