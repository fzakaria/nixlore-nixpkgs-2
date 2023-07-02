From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Sun, 02 Jul 2023 04:11:12 +0000
Message-ID: <194544.rc1249183437@nixpkgs.nixlore.dev>
In-Reply-To: <194544.rc1001660710@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev> <194544.rc1001660710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#discussion_r1249183437
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -13,14 +13,28 @@
> [...]
> +      hash = "sha256-r8cD52t1quWV0gBDLyEaa3cO4zOKrwR299Vfntnpyzw=";
> +    }
> +    else if stdenv.hostPlatform.system == "aarch64-darwin" then {
> +      arch = "darwin-arm64";
> +      libc = "unknown";
> +      hash = "sha256-VrZKQIc1oG+bgBKV11WoNq3Ny09tngKPLTJ6swW5FUg=";
> +    }
>      else throw "Unsupported architecture: ${stdenv.hostPlatform.system}";

Done, thank you for the suggestion.
