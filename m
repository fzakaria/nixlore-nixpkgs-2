From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concurrentqueue: init at 1.0.2.
Date: Mon, 25 Jan 2021 17:56:25 +0000
Message-ID: <110319.rc563927065@nixpkgs.nixlore.dev>
In-Reply-To: <110319.patch.84fda41a04ff@nixpkgs.nixlore.dev>
References: <110319@nixpkgs.nixlore.dev> <110319.patch.84fda41a04ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110319#discussion_r563927065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concurrentqueue/default.nix b/pkgs/development/libraries/concurrentqueue/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # The makefile uses relative paths so setting makefile or makeFlags doesn't work.
> +  preBuild = ''
> +    cd build
> +  '';
> +
> +  #_FORTIFY_SOURCE requires compiling with optimization (-O)
> +  NIX_CFLAGS_COMPILE = "-O";

Do you know if you can set CFLAGS instead? NIX_CFLAGS_COMPILE should be the last resort.
