From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.glfw: init at 2.2.0
Date: Fri, 10 Sep 2021 09:41:15 +0000
Message-ID: <137256.rc706045344@nixpkgs.nixlore.dev>
In-Reply-To: <137256.patch.3e10c97c8546@nixpkgs.nixlore.dev>
References: <137256@nixpkgs.nixlore.dev> <137256.patch.3e10c97c8546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137256#discussion_r706045344
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glfw/default.nix b/pkgs/development/python-modules/glfw/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  patches = [ ./search-path.patch ];
> +  postPatch = ''
> +    substituteInPlace glfw/library.py --replace "@GLFW@" '${glfw3}/lib'
> +  '';
> +  propagatedBuildInputs = [ glfw3 ];
> +
> +  doCheck = false;

Helps with future maintenance aka the next person could simply check if there are now test available :wink: 

```suggestion
  # Project has no tests
  doCheck = false;
```
