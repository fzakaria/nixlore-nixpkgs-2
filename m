From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sat, 27 Nov 2021 16:01:14 +0000
Message-ID: <136513.rc757794650@nixpkgs.nixlore.dev>
In-Reply-To: <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r757794650
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/file-read-backwards/default.nix b/pkgs/development/python-modules/file-read-backwards/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    pname = "file_read_backwards";
> +    inherit version;
> +    sha256 = "fd50d9089b412147ea3c6027e2ad905f977002db2918cf315d64eed23d6d6eb8";
> +  };
> +
> +  checkInputs = [ mock ];
> +  pythonImportsCheck = [ "mock" ];

Oh, `pythonImportsCheck` should verify that this package provides the expected modules. In this case, it should be:
```suggestion
  pythonImportsCheck = [ "file_read_backwards" ];
```
