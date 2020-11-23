From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: update script with Go module support
Date: Mon, 23 Nov 2020 18:49:12 +0000
Message-ID: <104696.rc528922803@nixpkgs.nixlore.dev>
In-Reply-To: <104696.patch.4d39016e82a9@nixpkgs.nixlore.dev>
References: <104696@nixpkgs.nixlore.dev> <104696.patch.4d39016e82a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104696#discussion_r528922803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -53,25 +73,53 @@ org="$(echo "$provider_source_url" | cut -d '/' -f 4)"
> [...]
> +EOS
> +)"
> +
> +if [ "$(jq -r '. | keys | index("vendorSha256")' <<< "$provider_data")" != "null" ]; then
> +  puts "provider is Go module will build to compute vendorSha256"
> +
> +  if [ "$(jq -r '.vendorSha256' <<< "$provider_data")" = "null" ]; then
> +

```suggestion
```
