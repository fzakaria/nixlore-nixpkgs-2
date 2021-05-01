From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glcontext: init at 2.3.3 and add as moderngl dep
Date: Sat, 01 May 2021 22:32:21 +0000
Message-ID: <121439.rc624575116@nixpkgs.nixlore.dev>
In-Reply-To: <121439.patch.87dfd5954fe7@nixpkgs.nixlore.dev>
References: <121439@nixpkgs.nixlore.dev> <121439.patch.87dfd5954fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121439#discussion_r624575116
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glcontext/default.nix b/pkgs/development/python-modules/glcontext/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "16kwrfjijn9bnb48rk17wapmhxq6g9s59zczh65imyncb9k82wkc";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  buildInputs = [ libGL libX11 ];
> +
> +  # tests fail because they try to open display => doCheck = false.

Does it work if you set LD_LIBRARY_PATH in `preCheck` instead of disabling the check phase?
