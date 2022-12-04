From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump minver.nix to 2.8
Date: Sun, 04 Dec 2022 06:05:25 +0000
Message-ID: <203361.rc1038914189@nixpkgs.nixlore.dev>
In-Reply-To: <203361@nixpkgs.nixlore.dev>
References: <203361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203361#discussion_r1038914189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -494,8 +494,9 @@ rec {
>         zipAttrsWith (name: values: values) [{a = "x";} {a = "y"; b = "z";}]
>         => { a = ["x" "y"]; b = ["z"] }
>    */
> -  zipAttrsWith =
> -    builtins.zipAttrsWith or (f: sets: zipAttrsWithNames (concatMap attrNames sets) f sets);
> +
> +  inherit (builtins) zipAttrsWith;

```suggestion
  inherit (builtins) zipAttrsWith;
```
not that people get confused if something belonged to that comment and was removed by accident
