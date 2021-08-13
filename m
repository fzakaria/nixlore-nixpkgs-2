From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: fix eval on unsupported platforms
Date: Fri, 13 Aug 2021 09:36:21 +0000
Message-ID: <133732.rc688381852@nixpkgs.nixlore.dev>
In-Reply-To: <133732.patch.371401cf6e0f@nixpkgs.nixlore.dev>
References: <133732@nixpkgs.nixlore.dev> <133732.patch.371401cf6e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133732#discussion_r688381852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/live555/default.nix b/pkgs/development/libraries/live555/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>        i686-linux = "linux";
>        x86_64-linux = "linux-64bit";
>        aarch64-linux = "linux-64bit";
> -    }.${stdenv.hostPlatform.system}}
> +    }.${stdenv.hostPlatform.system} or (throw "Unsupported platform ${system}")}

```suggestion
    }.${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system}")}
```
