From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: refactor scripts
Date: Sun, 13 Mar 2022 14:35:24 +0000
Message-ID: <163969.rc825457723@nixpkgs.nixlore.dev>
In-Reply-To: <163969.patch.8049d4a33015@nixpkgs.nixlore.dev>
References: <163969@nixpkgs.nixlore.dev> <163969.patch.8049d4a33015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163969#discussion_r825457723
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-all-providers b/pkgs/applications/networking/cluster/terraform-providers/update-all-providers
> @@ -5,18 +5,21 @@
> [...]
> -echo "Will update providers:"
> -echo "${providers}"
> +cat <<EOF
> +Will update ${#providers[@]} providers:
> 
> -for provider in ${providers}; do
> -  echo "Updating ${provider}"
> +${providers[@]}

nit: use `${providers[*]}` when it gets splatted in a string. You can also set `IFS='\n'` to print them each on a separate line.
