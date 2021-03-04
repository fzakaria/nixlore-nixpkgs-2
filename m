From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Thu, 04 Mar 2021 03:02:39 +0000
Message-ID: <113620.rc587021168@nixpkgs.nixlore.dev>
In-Reply-To: <113620.patch.c026da405631@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.patch.c026da405631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r587021168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "1.5.12";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-XLbBJvNRmH8W9SnOjF7zUbazRYFCMW6SEO2wKN/2VTY=";
> +  };
> +
> +  checkInputs = with python3Packages; [ flexmock pytest pytest-cov ];

```suggestion
  checkInputs = with python3Packages; [ flexmock pytestCheckHook pytest-cov ];
```
