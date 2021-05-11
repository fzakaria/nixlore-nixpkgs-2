From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Tue, 11 May 2021 17:46:42 +0000
Message-ID: <122607.rc630398168@nixpkgs.nixlore.dev>
In-Reply-To: <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev> <122607.patch.40f4afaf3fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#discussion_r630398168
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  checkInputs = [
> +    pretend
> +    pytest
> +  ];
> +
> +  # integration tests require docker and networking
> +  checkPhase = "pytest --ignore=tests/integration";

Use `pytestCheckHook` and `disabledTestPaths`.
