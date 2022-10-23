From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ArchiSteamFarm: 5.2.8.3 -> 5.3.1.2
Date: Sun, 23 Oct 2022 17:34:44 +0000
Message-ID: <196057.rc1002743985@nixpkgs.nixlore.dev>
In-Reply-To: <196057.patch.b38799bbb4b7@nixpkgs.nixlore.dev>
References: <196057@nixpkgs.nixlore.dev> <196057.patch.b38799bbb4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196057#discussion_r1002743985
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/update.sh b/pkgs/applications/misc/ArchiSteamFarm/update.sh
> @@ -15,15 +13,14 @@ if [[ "$new_version" == "$old_version" ]]; then
> [...]
>  fi
>  
>  $(nix-build -A ArchiSteamFarm.fetch-deps --no-out-link) "$deps_file"
>  
> -cd "$asf_path"
> -./web-ui/update.sh
> +cd "$asf_path"/web-ui/
> +./update.sh

I think it would look a lot more intuative if we could use `exec "$asf_path"/web-ui/update.sh`, not sure if the script depends on the working directory though.
