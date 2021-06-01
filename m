From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Tue, 01 Jun 2021 14:43:15 +0000
Message-ID: <119856.rc643169514@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r643169514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/oci/upload-image.sh b/nixos/maintainers/scripts/oci/upload-image.sh
> @@ -0,0 +1,98 @@
> [...]
> +par_id="$(
> +  oci os preauth-request list \
> +    --bucket-name "$bucket" \
> +    --raw-output \
> +    --query "data[0].id"
> +)"
> +
> +if [ ! -z "$par_id" ]; then

```suggestion
if [[ -n $par_id ]]; then
```
