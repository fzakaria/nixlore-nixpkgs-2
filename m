From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: update script with Go module support
Date: Mon, 23 Nov 2020 18:49:42 +0000
Message-ID: <104696.rc528923091@nixpkgs.nixlore.dev>
In-Reply-To: <104696.patch.4d39016e82a9@nixpkgs.nixlore.dev>
References: <104696@nixpkgs.nixlore.dev> <104696.patch.4d39016e82a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104696#discussion_r528923091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -53,25 +73,53 @@ org="$(echo "$provider_source_url" | cut -d '/' -f 4)"
> [...]
> +  fi
> 
> -original_provider_list="$(mktemp)"
> -cat providers.json > "$original_provider_list"
> +  build_output="$(mktemp)"
> +  set +e
> +  nix-build -A "terraform-providers.$provider_name" 2>&1 | tee "$build_output"
> +  set -e

```suggestion
  nix-build -A "terraform-providers.$provider_name" 2>&1  || true | tee "$build_output"
```

I am not 100% sure about this one.
