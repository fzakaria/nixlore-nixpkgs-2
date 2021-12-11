From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: init at 1.0.9
Date: Sat, 11 Dec 2021 09:15:54 +0000
Message-ID: <150004.rc767133217@nixpkgs.nixlore.dev>
In-Reply-To: <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
References: <150004@nixpkgs.nixlore.dev> <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150004#discussion_r767133217
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    hash = "sha256-S3sbMHowo8sSJy2bHcoNE7Zr09QVtKzrCkB/CYPzQaM=";
> +    extension = "zip";
> +  };
> +
> +  nativeBuildInputs = [
> +    libmysqlclient
> +  ];
> +

Please add `pythonImportsCheck` as safe-guard.


```suggestion

    pythonImportsCheck = [ "mariadb" ];
```
