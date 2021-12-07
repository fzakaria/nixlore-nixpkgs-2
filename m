From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdownify: init at 0.10.1
Date: Tue, 07 Dec 2021 15:59:18 +0000
Message-ID: <149376.rc764138784@nixpkgs.nixlore.dev>
In-Reply-To: <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
References: <149376@nixpkgs.nixlore.dev> <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149376#discussion_r764138784
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = [ beautifulsoup4 ];
> +
> +  nativeBuildInputs =  [ flake8 ];
> +
> +  checkInputs = [ pytest ];
> +
> +  pythonImportsCheck = [ name ];

This is unusual. Most packages are using a different approach.

```suggestion
  pythonImportsCheck = [ "markdownify" ];
```
