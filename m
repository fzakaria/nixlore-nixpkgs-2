From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: Fix deps
Date: Fri, 27 Oct 2023 13:49:25 +0000
Message-ID: <239085.rc1374614708@nixpkgs.nixlore.dev>
In-Reply-To: <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
References: <239085@nixpkgs.nixlore.dev> <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239085#discussion_r1374614708
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/checksec/0001-Drop-env-purging.patch b/pkgs/os-specific/linux/checksec/0001-Drop-env-purging.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/checksec
> ++++ b/checksec
> +@@ -3,7 +3,7 @@
> + # in the src directory. Any updates to this file will be overwritten when generated
> +
> + # sanitize the environment before run
> +-[[ "$(env | /bin/sed -r -e '/^(PWD|SHLVL|_)=/d')" ]] && exec -c "$0" "$@"
> ++[[ "$(env | /bin/sed -r -e '/^(PWD|SHLVL|_)=/d')" ]]

Isn't this just a No-Op now? Might as well remove the line.
