From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: add security.really
Date: Thu, 05 Oct 2023 12:32:30 +0000
Message-ID: <259159.rc1347349749@nixpkgs.nixlore.dev>
In-Reply-To: <259159.patch.b7279c226d9b@nixpkgs.nixlore.dev>
References: <259159@nixpkgs.nixlore.dev> <259159.patch.b7279c226d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259159#discussion_r1347349749
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/really/package.nix b/pkgs/by-name/re/really/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "310750eda00f8825bcde2f4f7cbd786a9f81fe01";
> +  };
> +
> +  nativeBuildInputs = [
> +  ];
> +
> +  buildPhase = ''
> +    gcc -o really -DREALLY_CHECK_GID=0 cprogs/{really.c,myopt.c}

`REALLY_CHECK_GID=0` means that `really` will check whether the user who executes `really` is a member of GID 0.

Ideally this would be configurable, but that's a bit awkward, given it's a compile time variable (for good reason: no config).
