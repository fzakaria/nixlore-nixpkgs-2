From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Fri, 17 Feb 2023 13:01:53 +0000
Message-ID: <197899.rc1109777482@nixpkgs.nixlore.dev>
In-Reply-To: <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev> <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#discussion_r1109777482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -79,6 +83,22 @@ let
> [...]
> +      raw_data = fromJSON (readFile file);
> +    in
> +    listToAttrs (map
> +      ({ name, revision, ... }: {
> +        inherit name;
> +        value = revision;
> +      })
> +      raw_data.browsers);

```suggestion
    listToAttrs (map (
      { name, revision, ... }: {
        inherit name;
        value = revision;
      }
    ) raw_data.browsers);
```
