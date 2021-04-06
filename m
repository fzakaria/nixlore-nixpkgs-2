From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.greenlet: 0.4.17 -> 1.0.0
Date: Tue, 06 Apr 2021 20:15:38 +0000
Message-ID: <118627.rc608150769@nixpkgs.nixlore.dev>
In-Reply-To: <118627.rc607654708@nixpkgs.nixlore.dev>
References: <118627@nixpkgs.nixlore.dev> <118627.rc607654708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118627#discussion_r608150769
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meinheld/default.nix b/pkgs/development/python-modules/meinheld/default.nix
> @@ -9,6 +9,12 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # Allow greenlet-1.0.0.
> +    # See https://github.com/mopemope/meinheld/pull/123
> +    ./ease-greenlet-requirement.patch
> +  ];
> +

I usually prefer a patches (and from upstream as much as possible) since the patch will fail to apply after an update, but `substituteInPlace` can  hand long after they became useless.

Anyway, I changed for `substituteInPlace` and removed the patch.
