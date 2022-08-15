From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Mon, 15 Aug 2022 16:58:52 +0000
Message-ID: <186703.rc945948737@nixpkgs.nixlore.dev>
In-Reply-To: <186703.patch.7557be5546c8@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev> <186703.patch.7557be5546c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#discussion_r945948737
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook-shim/default.nix b/pkgs/development/python-modules/notebook-shim/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  preCheck = ''
> +    mv notebook_shim/conftest.py notebook_shim/tests
> +    cd notebook_shim/tests
> +  '';
> +
> +  # TODO: understand & possibly fix why tests fail. On github most testfiles
> +  # have been comitted with msgs "wip" though.
> +  doCheck = false;

failing tests seem to be a bug. this is also reported upstream: https://github.com/jupyter/notebook_shim/issues/10
