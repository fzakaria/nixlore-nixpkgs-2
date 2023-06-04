From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pw: init at 2.6.0
Date: Sun, 04 Jun 2023 15:06:44 +0000
Message-ID: <235918.rc1216789806@nixpkgs.nixlore.dev>
In-Reply-To: <235918@nixpkgs.nixlore.dev>
References: <235918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235918#discussion_r1216789806
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-pw/default.nix b/pkgs/applications/version-management/git-pw/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    pytest
> +    pytest-cov
> +    git
> +  ];
> +
> +  pythonImportsCheck = [ "git_pw" ];

Does it make sense to do an imports check for an application?  If this is also usable as a library, then it should live in python-modules and use `toPythonApplication` in all-packages as documented in the Nixpkgs manual.
