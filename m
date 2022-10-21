From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: enable building on Darwin and aarch64-linux
Date: Fri, 21 Oct 2022 11:03:34 +0000
Message-ID: <194544.rc1001660710@nixpkgs.nixlore.dev>
In-Reply-To: <194544.patch.22d953a31937@nixpkgs.nixlore.dev>
References: <194544@nixpkgs.nixlore.dev> <194544.patch.22d953a31937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194544#discussion_r1001660710
X-GitHub-Login: SuperSandro2000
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

This should be solved via an attrset rather than chained if else.
