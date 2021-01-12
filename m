From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Tue, 12 Jan 2021 12:10:31 +0000
Message-ID: <96763.rc555724448@nixpkgs.nixlore.dev>
In-Reply-To: <96763.patch.b9bb98cf49c2@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev> <96763.patch.b9bb98cf49c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#discussion_r555724448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -1,9 +1,14 @@
> [...]
> +, useP11kit ? true, p11-kit ? null
>  , # allow FIPS mode. Note that this makes the output non-reproducible.
>    # https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/NSS_Tech_Notes/nss_tech_note6
>    enableFIPS ? false
>  }:
>  
> +assert useP11kit -> p11-kit != null;
> +

```suggestion
```
