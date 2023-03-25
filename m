From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Sat, 25 Mar 2023 20:59:40 +0000
Message-ID: <223117.rc1148431946@nixpkgs.nixlore.dev>
In-Reply-To: <223117.patch.01b3e4487a56@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev> <223117.patch.01b3e4487a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#discussion_r1148431946
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -1,72 +1,64 @@
> [...]
> +  # map of nix platform -> expected url platform
> +  platformMap = {
> +    x86_64-linux = "linux-x86_64";
> +    aarch64-linux = "linux-arm64";
> +  };
>  
> -  vendorHash = "sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=";
> +  platformUrl = if platformMap ? ${stdenv.hostPlatform.system} then platformMap.${stdenv.hostPlatform.system} else throw "Unsupported architecture";

Return `null` instead of throw then use `meta.platforms` to define platform support

Example: https://github.com/NixOS/nixpkgs/blob/a763e007eda79e9f3326c2b94734bf053063c927/pkgs/applications/networking/instant-messengers/discord/default.nix#L53
