From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: Add dependencies for 3.0.5
Date: Fri, 07 May 2021 22:20:27 +0000
Message-ID: <122112.rc628573461@nixpkgs.nixlore.dev>
In-Reply-To: <122112.patch.73c3c6ac1988@nixpkgs.nixlore.dev>
References: <122112@nixpkgs.nixlore.dev> <122112.patch.73c3c6ac1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122112#discussion_r628573461
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pathy/default.nix b/pkgs/development/python-modules/pathy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-nb8my/5rkc7thuHnXZHe1Hg8j+sLBlYyJcLHWrrKZ5M=";
> +  };
> +
> +  propagatedBuildInputs = [ smart_open typer google-cloud-storage ];
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt --replace "smart-open>=2.2.0,<4.0.0" "smart-open>=2.2.0"

just a little more readable
```suggestion
    substituteInPlace requirements.txt \
      --replace "smart-open>=2.2.0,<4.0.0" "smart-open>=2.2.0"
```
