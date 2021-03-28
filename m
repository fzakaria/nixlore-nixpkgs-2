From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apkid: init at 2.1.1, python3Packages.yara-python: init at 4.0.5
Date: Sun, 28 Mar 2021 20:01:36 +0000
Message-ID: <117873.rc602925129@nixpkgs.nixlore.dev>
In-Reply-To: <117873@nixpkgs.nixlore.dev>
References: <117873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117873#discussion_r602925129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apkid/default.nix b/pkgs/development/python-modules/apkid/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  postPatch = ''
> +    # Prepare the YARA rules
> +    ${python3.interpreter} prep-release.py

This seems more suitable for `preBuild`.
