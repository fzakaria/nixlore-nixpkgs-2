From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: various
Date: Sun, 27 Nov 2022 19:20:42 +0000
Message-ID: <203000.rc1032996926@nixpkgs.nixlore.dev>
In-Reply-To: <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev> <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000#discussion_r1032996926
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -17,15 +17,18 @@ let
>      ({ owner
>       , repo
>       , rev
> -     , version
> +     , spdx ? "UNSET"
> +     , version ? "${lib.removePrefix "v" rev}"

```suggestion
     , version ? lib.removePrefix "v" rev
```
the interpolation is not needed here
