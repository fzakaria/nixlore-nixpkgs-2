From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Wed, 23 Aug 2023 16:53:15 +0000
Message-ID: <247367.rc1303298390@nixpkgs.nixlore.dev>
In-Reply-To: <247367.patch.aebb003f2f9b@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.patch.aebb003f2f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1303298390
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    libssh
> +    cython
> +    setuptools
> +    toml
> +    expandvars
> +  ];

Are all of these (except maybe `libssh`) build-only dependencies? If so, we should move them into `nativeBuildInputs`. (I'm sorry but I'm personally not quite sure where `libssh` belongs exactly, so we can put it wherever it works for now.)

Can you also add `wheel`, `setuptools_scm`, and `setuptools-scm-git-archive`? There is some code in `staging-next` right now that starts enforcing stronger build-time dependency validation.

If you're able to update setuptools-scm to 7+, .git_archival.txt can be updated following the instructions [here](https://pypi.org/project/setuptools-scm-git-archive/) and setuptools-scm-git-archive can be removed.
