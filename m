From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Default to not including the rails express patches in ruby derivations
Date: Mon, 09 Jan 2023 14:48:38 +0000
Message-ID: <209353.rc1064722043@nixpkgs.nixlore.dev>
In-Reply-To: <209353.patch.84ebfb140f05@nixpkgs.nixlore.dev>
References: <209353@nixpkgs.nixlore.dev> <209353.patch.84ebfb140f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209353#discussion_r1064722043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -91,10 +91,10 @@ let
>          enableParallelBuilding = true;
>  
>          patches =
> -          (import ./patchsets.nix {
> +          if useRailsExpress then (import ./patchsets.nix {

```suggestion
          lib.optionals useRailsExpress (import ./patchsets.nix {
```
