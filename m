From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Fri, 07 Oct 2022 15:03:20 +0000
Message-ID: <194457.rc990188488@nixpkgs.nixlore.dev>
In-Reply-To: <194457.rc989965449@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.rc989965449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r990188488
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    pcre2.dev
> +    xz.dev
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  preBuild = ''
> +    patchShebangs .

I can move to postPatch, but it really needs to be everything that it is an executable (and this is a check that `patchShebangs` already do, so it doesn't make sense to try to filter to everything that it is an executable first).
