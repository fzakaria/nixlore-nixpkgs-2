From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Mon, 23 Nov 2020 13:14:29 +0000
Message-ID: <104667.rc528693966@nixpkgs.nixlore.dev>
In-Reply-To: <104667.patch.071f99560451@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.patch.071f99560451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r528693966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -47,31 +96,41 @@ prefetch_github() {
> [...]
> -cat providers.json > "$original_provider_list"
> +if [[ $old_vendor_sha256 != "null" || "$vendor" = 1 ]]; then
> +  update_attr vendorSha256 "0000000000000000000000000000000000000000000000000000000000000000"
> +  # Hackish way to find out the desired sha256. First build, then extract the
> +  # error message from the logs.
> +  set +e
> +  logs=$(nix-build "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>&1)
> +  set -e

```suggestion
  logs=$(nix-build "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>&1 || true)
```
