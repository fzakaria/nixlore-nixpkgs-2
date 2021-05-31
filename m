From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jep: init at 3.9.1
Date: Mon, 31 May 2021 09:59:40 +0000
Message-ID: <124184.rc642371430@nixpkgs.nixlore.dev>
In-Reply-To: <124184.rc642152609@nixpkgs.nixlore.dev>
References: <124184@nixpkgs.nixlore.dev> <124184.rc642152609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124184#discussion_r642371430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jep/default.nix b/pkgs/development/python-modules/jep/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "fM0lqSoZo5FQTnZpQBkL3NTWs6hIjKSjrcjrjNWBwMs=";
> +  };
> +
> +  buildInputs = [ jre ];
> +  propagatedBuildInputs = optionals numpySupport [ numpy ];

```suggestion
  propagatedBuildInputs = lib.optional numpySupport numpy;
```
