From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apkid: init at 2.1.1, python3Packages.yara-python: init at 4.0.5
Date: Tue, 06 Apr 2021 09:41:21 +0000
Message-ID: <117873.rc607699866@nixpkgs.nixlore.dev>
In-Reply-To: <117873.rc602925129@nixpkgs.nixlore.dev>
References: <117873@nixpkgs.nixlore.dev> <117873.rc602925129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117873#discussion_r607699866
X-GitHub-Login: fabaff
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

Moved to `preBuild`.
