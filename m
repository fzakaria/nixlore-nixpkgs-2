From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:48:26 +0000
Message-ID: <121583.rc637565462@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565462
X-GitHub-Login: SuperSandro2000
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

is there something in here which is likely to fail? Maybe we should just append a ``|| true`` to that command instead.
