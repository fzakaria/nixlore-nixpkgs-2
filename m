From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glcontext: init at 2.3.3 and add as moderngl dep
Date: Sun, 02 May 2021 15:22:05 +0000
Message-ID: <121439.rc624711462@nixpkgs.nixlore.dev>
In-Reply-To: <121439.rc624575116@nixpkgs.nixlore.dev>
References: <121439@nixpkgs.nixlore.dev> <121439.rc624575116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121439#discussion_r624711462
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

I think it's fine to disable tests given that they require a display. If this were a highly-used package, you could write a NixOS test for it (running in a VM and all) but it doesn't make sense to do that in this case.

Either way, I think setting `doCheck` to `false` implies that `checkPhase` does not run even if you explicitly set it, so `pytest` is not being run. If you confirm that's the case, I think adding a comment pointing to this discussion is better than having a dummy`checkPhase`.
