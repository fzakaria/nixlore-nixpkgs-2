From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_24: init at 24.0.5
Date: Mon, 10 Jul 2023 08:49:29 +0000
Message-ID: <225309.rc1257929414@nixpkgs.nixlore.dev>
In-Reply-To: <225309.patch.1c353c50ff6f@nixpkgs.nixlore.dev>
References: <225309@nixpkgs.nixlore.dev> <225309.patch.1c353c50ff6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225309#discussion_r1257929414
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -233,16 +228,16 @@ rec {
> [...]
>        # Generate legacy pages from markdown
> -      echo "Generate legacy manpages"
> -      ./man/md2man-all.sh -q
> +      #echo "Generate legacy manpages"
> +      #./man/md2man-all.sh -q
>  
> -      installManPage man/*/*.[1-9]
> +      #installManPage man/*/*.[1-9]

Should we execute this conditionally instead of removing it also from older versions ?
As it is today, it's kind-of a breaking changes (removes the man pages from older docker versions), but we could try to make it so only `docker_24` not having it generated ?
