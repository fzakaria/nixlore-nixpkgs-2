From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add python diagrams from GitHub
Date: Thu, 26 Nov 2020 20:53:56 +0000
Message-ID: <102060.rc531221193@nixpkgs.nixlore.dev>
In-Reply-To: <102060.rc514480930@nixpkgs.nixlore.dev>
References: <102060@nixpkgs.nixlore.dev> <102060.rc514480930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102060#discussion_r531221193
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # I did not investigate whether/why the others are listed yet:
> +  #
> +  #[tool.poetry.dev-dependencies]
> +  #pylint = "^2.4"
> +  #rope = "^0.14.0"
> +  #isort = "^4.3"
> +
> +  checkInputs = [ pytest ];

pytest is compatible, but should be
```suggestion
  checkInputs = [ pytestCheckHook ];
```
to ensure tests are running.

However, the current checkphase doesn't use it all... so ?
