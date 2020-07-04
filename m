From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaggle: init at 1.5.6
Date: Sat, 04 Jul 2020 14:28:14 +0000
Message-ID: <92147.rc449777631@nixpkgs.nixlore.dev>
In-Reply-To: <92147.patch.e97b8b629c20@nixpkgs.nixlore.dev>
References: <92147@nixpkgs.nixlore.dev> <92147.patch.e97b8b629c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92147#discussion_r449777631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    requests
> +    six
> +    tqdm
> +    urllib3
> +  ];
> +
> +  # Tests try to access the network.
> +  doCheck = false;

just to make sure it's not trivially broken by dependency bumps
```suggestion
  checkPhase = ''
    $out/bin/kaggle --help > /dev/null
  '';
  pythonImportsCheck = [ "kaggle" ];
```
