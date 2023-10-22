From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sun, 22 Oct 2023 19:24:50 +0000
Message-ID: <245394.rc1367957195@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.acd21dad52d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1367957195
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -77,6 +77,14 @@ let
>        type = types.path;
>        apply = s: "<" + toString s;
>      };
> +    api-origin = mkOption {
> +      description = lib.mdDoc "Origin URL for API, 100 more than web.";

I know you just moved this, but could we change this description? It doesn't inherently make sense. Anyone looking at this description will also be able to see the default, so I propose we just remove the last part.

```suggestion
      description = lib.mdDoc "Origin URL for the API";
```
