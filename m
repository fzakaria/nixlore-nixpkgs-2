From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Fri, 02 Oct 2020 07:42:08 +0000
Message-ID: <99198.rc498662226@nixpkgs.nixlore.dev>
In-Reply-To: <99198.rc498231480@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.rc498231480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r498662226
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -0,0 +1,55 @@
> [...]
> +# shellcheck shell=bash
> +#
> +# Update a terraform provider to the latest version advertised at
> +# the provider source address.
> +set -euo pipefail
> +
> +# TODO: document usage
> +provider_name="$1"


I'm inclined to provide two additional scripts, one to add a provider to `providers.json` from it's registry URL (as opposed to exhaustively add all providers). And one script to update all known providers.

```bash
# update-all-providers
jq 'keys[]' providers.json | xargs ./update-provider
```

I should be able to also re-use much of `update-provider` to create `add-provider registry.terraform.io/some/provider`

Any thoughts?

I will absolutely look at using `update-provider` with the `updateScript` framework :heart:
