From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaiscr: init at unstable-2020-10-21
Date: Sun, 04 Dec 2022 09:44:23 +0000
Message-ID: <204375.rc1038939418@nixpkgs.nixlore.dev>
In-Reply-To: <204375.patch.d6d9bac41724@nixpkgs.nixlore.dev>
References: <204375@nixpkgs.nixlore.dev> <204375.patch.d6d9bac41724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204375#discussion_r1038939418
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kaiscr/default.nix b/pkgs/applications/video/kaiscr/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  format = "other";
> +  dontUseSetuptoolsBuild = true;
> +  dontUsePipInstall = true;
> +  dontUseSetuptoolsCheck = true;
> +
> +  postPatch = ''
> +    # kailive isn't marked as exec
> +    chmod +x kailive.py

I think this can be replaced by `install -Dm755` in the `installPhase`.
