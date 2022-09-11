From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Sun, 11 Sep 2022 16:08:45 +0000
Message-ID: <188322.rc967852088@nixpkgs.nixlore.dev>
In-Reply-To: <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev> <188322.patch.1b8e3d4dbced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#discussion_r967852088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,39 +1,179 @@
> [...]
> +
> +      sourceProvenance = with lib.sourceTypes; [
> +        fromSource
> +      ];
> +    };
>    };
> -}
> +}.${stdenv.hostPlatform.system}

```suggestion
}.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")
```
