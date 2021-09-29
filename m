From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img: init 0.5.11
Date: Wed, 29 Sep 2021 15:02:23 +0000
Message-ID: <139917.rc718612391@nixpkgs.nixlore.dev>
In-Reply-To: <139917.rc718606627@nixpkgs.nixlore.dev>
References: <139917@nixpkgs.nixlore.dev> <139917.rc718606627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139917#discussion_r718612391
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/img/default.nix b/pkgs/development/tools/img/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  postPatch = ''
> +    substituteInPlace ./internal/unshare/unshare.c \
> +      --replace "/usr/bin/newgidmap" "/run/wrappers/bin/newgidmap" \
> +      --replace "/usr/bin/newuidmap" "/run/wrappers/bin/newuidmap"

Like here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/nsjail/default.nix#L27
