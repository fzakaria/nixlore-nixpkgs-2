From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.karton-dashboard: init at 1.1.0
Date: Wed, 14 Apr 2021 22:07:25 +0000
Message-ID: <119214.rc613617609@nixpkgs.nixlore.dev>
In-Reply-To: <119214.rc611684771@nixpkgs.nixlore.dev>
References: <119214@nixpkgs.nixlore.dev> <119214.rc611684771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119214#discussion_r613617609
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karton-dashboard/default.nix b/pkgs/development/python-modules/karton-dashboard/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "Flask==1.1.1" "Flask" \
> +      --replace "karton-core==4.1.0" "karton-core"
> +  '';
> +
> +  # Project has no tests. pythonImportsCheck requires MinIO configuration
> +  doCheck = false;

`pythonImportsCheck` doesn't work for me (as state in the comment).
