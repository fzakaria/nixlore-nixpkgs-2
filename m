From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Wed, 23 Aug 2023 16:55:46 +0000
Message-ID: <247367.rc1303301029@nixpkgs.nixlore.dev>
In-Reply-To: <247367.patch.aebb003f2f9b@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.patch.aebb003f2f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1303301029
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cython
> +    setuptools
> +    toml
> +    expandvars
> +  ];
> +
> +  # Tests can only be executed against an installed pylibssh package
> +  doCheck = false;

What error do you receive when you try to run the tests? For Python, the check phase is moved to the install check phase, and we install the built wheel first before running the tests. Since your source code is under the `src` directory, I don't expect there to be a name conflict when importing.
