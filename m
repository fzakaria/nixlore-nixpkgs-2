From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.durus: init at 4.2
Date: Wed, 27 Apr 2022 20:10:20 +0000
Message-ID: <170642.rc860204548@nixpkgs.nixlore.dev>
In-Reply-To: <170642.patch.49eeda13c607@nixpkgs.nixlore.dev>
References: <170642@nixpkgs.nixlore.dev> <170642.patch.49eeda13c607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170642#discussion_r860204548
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [  ];
> +
> +  # Checks disabled due to the fact that this needs a
> +  # python unittest framework called 'sancho' which is not
> +  # covered in nixpkgs yet.
> +  doCheck = false;

`pythonImportsCheck` allows us to verify that at least it's possible to import the built module:

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "durus.connection" /* other modules */ ];
```
