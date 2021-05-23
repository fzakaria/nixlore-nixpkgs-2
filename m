From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 18:59:16 +0000
Message-ID: <121583.rc637587240@nixpkgs.nixlore.dev>
In-Reply-To: <121583.rc637565462@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.rc637565462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637587240
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -63,12 +122,22 @@ trap clean_up SIGINT
> [...]
>  
>  # Note that we are only looking to update extensions that are already installed.
> -for i in $($CODE --list-extensions)
> -do
> -    OWNER=$(echo "$i" | cut -d. -f1)
> -    EXT=$(echo "$i" | cut -d. -f2)
> +(
> +    set +e

The script is meant to run even if some extensions are not updated successfully.
Suggestions applied.
