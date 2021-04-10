From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apkid: init at 2.1.1, python3Packages.yara-python: init at 4.0.5
Date: Sat, 10 Apr 2021 23:53:56 +0000
Message-ID: <117873.rc611107340@nixpkgs.nixlore.dev>
In-Reply-To: <117873.rc611057173@nixpkgs.nixlore.dev>
References: <117873@nixpkgs.nixlore.dev> <117873.rc611057173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117873#discussion_r611107340
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apkid/default.nix b/pkgs/development/python-modules/apkid/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  preBuild = ''
> +    # Prepare the YARA rules
> +    ${python3.interpreter} prep-release.py

I don't see the issue with the different interpreter/dependencies after moving to `python3.pkgs.buildPythonApplication` as suggested in the previous comment.
