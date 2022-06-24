From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Fri, 24 Jun 2022 10:25:29 +0000
Message-ID: <178441.rc905933826@nixpkgs.nixlore.dev>
In-Reply-To: <178441.rc905925319@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev> <178441.rc905925319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#discussion_r905933826
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
> @@ -0,0 +1,45 @@
> +{ lib, fetchFromGitHub, fetchYarnDeps, mkYarnPackage }:
> +let
> +  inherit (import ./common.nix { inherit lib fetchFromGitHub; })

I guess you mean this:

```
inherit (import ./common.nix { }) a b c;

buildGoModule {
  # xyz
  inherit a b c;
}
```

to

```
common = inherit (import ./common.nix { });

buildGoModule {
  # xyz
  inherit (common) a b c;
}
```

---

I was also debating whether we should just have a general `commonGo` that holds stuff like `src` `version` `vendorSha256` `ldflags` etc and just do

```
inherit (import ./common.nix { }) commonGo meta;

buildGoModule (commonGo // {
  # xyz
  meta = meta // {
  };
})
```
