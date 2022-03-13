From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: refactor scripts
Date: Sun, 13 Mar 2022 21:31:46 +0000
Message-ID: <163969.rc825506698@nixpkgs.nixlore.dev>
In-Reply-To: <163969.rc825457723@nixpkgs.nixlore.dev>
References: <163969@nixpkgs.nixlore.dev> <163969.rc825457723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163969#discussion_r825506698
X-GitHub-Login: zowoq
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

Changed to use `*`. Not using separate lines is intentional as ~135 providers is a bit spammy in a terminal.
