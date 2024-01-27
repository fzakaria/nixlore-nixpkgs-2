From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Sat, 27 Jan 2024 20:46:10 +0000
Message-ID: <249553.rc1468640829@nixpkgs.nixlore.dev>
In-Reply-To: <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1468640829
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    cmakeFlags = [
> +      "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=off"
> +    ];
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      install -m 0644 *.so $out

BTW these permissions don't look good to me for shared objects.
