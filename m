From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 15:16:24 +0000
Message-ID: <115189.rc588372874@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.90df4f769af8@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.90df4f769af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r588372874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-jeOLF7xDjfNu7erNVGzwUwOrhxhVrwZp/E6N9R8q35Q=";
> +  };
> +
> +  # tests fail in Nix sandbox
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "plyer" ];
```
