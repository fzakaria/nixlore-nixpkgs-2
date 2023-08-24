From: "geluk" <geluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Thu, 24 Aug 2023 19:46:47 +0000
Message-ID: <247367.rc1304789042@nixpkgs.nixlore.dev>
In-Reply-To: <247367.rc1303298390@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.rc1303298390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1304789042
X-GitHub-Login: geluk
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

Yes, that is correct. `libssh` is a runtime dependency, so I have kept it here, and moved all other dependencies to `nativeBuildInputs`, including the ones you mentioned (except `setuptools-scm-git-archive` since somebody else already updated `setuptools-scm` to 7.1.0, and `git_archival.txt` has been updated already).
