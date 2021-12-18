From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 16:57:38 +0000
Message-ID: <149532.rc771844275@nixpkgs.nixlore.dev>
In-Reply-To: <149532@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771844275
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/eval-cacheable-options.nix b/nixos/modules/misc/eval-cacheable-options.nix
> @@ -0,0 +1,53 @@
> [...]
> +    config = config.config;
> +    options = eval.options;
> +    version = release;
> +    revision = "release-${release}";
> +    prefix = modulesPath;
> +  };
> +in
> +  docs.optionsNix

This file isn't a module so it shouldn't be in `nixos/modules` but `nixos/` or `nixos/lib` or something.
