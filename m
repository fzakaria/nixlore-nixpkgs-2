From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkservice: init at 0.3
Date: Fri, 24 Jun 2022 19:10:25 +0000
Message-ID: <178727.rc906328481@nixpkgs.nixlore.dev>
In-Reply-To: <178727.rc905015933@nixpkgs.nixlore.dev>
References: <178727@nixpkgs.nixlore.dev> <178727.rc905015933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178727#discussion_r906328481
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chkservice/default.nix b/pkgs/tools/admin/chkservice/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256:0dfvm62h6dwg18f17fn58nr09mfh6kylm8wy88j00fiy13l4wnb6";
> +  };
> +
> +  # Tools needed during build time
> +  nativeBuildInputs = [
> +    cmake
> +    # Makes the build faster, adds less than half a megabyte to the build
> +    # dependencies

I think if we remove the comment we should also remove ninja. It's not a dependency of this package, if at all it should be a dependency of cmake itself. This comment gives an explanation as to why ninja is there even though it's not a dependency.
