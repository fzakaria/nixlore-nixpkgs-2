From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img: init 0.5.11
Date: Wed, 29 Sep 2021 14:56:36 +0000
Message-ID: <139917.rc718606627@nixpkgs.nixlore.dev>
In-Reply-To: <139917.patch.97bdb492cb96@nixpkgs.nixlore.dev>
References: <139917@nixpkgs.nixlore.dev> <139917.patch.97bdb492cb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139917#discussion_r718606627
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

Shouldn't this point to something like `${package}/bin/{newgidmap,newuidmap}` instead :thinking: ?
