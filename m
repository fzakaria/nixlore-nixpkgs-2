From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: init at 2.4.3
Date: Wed, 16 Feb 2022 16:21:35 +0000
Message-ID: <158754.rc808189646@nixpkgs.nixlore.dev>
In-Reply-To: <158754.patch.030962a9c08b@nixpkgs.nixlore.dev>
References: <158754@nixpkgs.nixlore.dev> <158754.patch.030962a9c08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158754#discussion_r808189646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, stdenv, fetchFromGitHub, Carbon, Cocoa, SkyLight }:
> +
> +let
> +  target = {
> +    "aarch64-darwin" = "arm";
> +    "x86_64-darwin" = "x86";
> +  }.${stdenv.hostPlatform.system};

```suggestion
  }.${stdenv.hostPlatform.system} or throw "Unsupported system: ${system}";
```

otherwise eval fails on linux.
