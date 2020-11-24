From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Tue, 24 Nov 2020 18:24:20 +0000
Message-ID: <104667.rc529788569@nixpkgs.nixlore.dev>
In-Reply-To: <104667.patch.071f99560451@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.patch.071f99560451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r529788569
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -47,31 +88,62 @@ prefetch_github() {
> [...]
> -original_provider_list="$(mktemp)"
> -cat providers.json > "$original_provider_list"
> +if [[ $old_vendor_sha256 != "null" || "$vendor" = 1 ]]; then
> +  update_attr vendorSha256 "0000000000000000000000000000000000000000000000000000000000000000"
> +  # Hackish way to find out the desired sha256. First build, then extract the
> +  # error message from the logs.
> +  logs=$(nix-build "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>&1 || true)
> +  [[ $logs =~ got:\ +([^\ ]+) ]]

:tipping_hand_person: When the match fails it causes the script to exit. Since we don't output `logs` anywhere we have no information to debug.

Could we let the script run till the end which will execute ` nix-build "$repo_root" -A "terraform-providers.$provider_name"` and display the build error. Alternatively, output `logs` when the match fails.
