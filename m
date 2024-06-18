From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtcqs: init at 0.6.2
Date: Tue, 18 Jun 2024 15:24:02 +0000
Message-ID: <260371.rc1644654362@nixpkgs.nixlore.dev>
In-Reply-To: <260371.patch.75bc05018a71@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev> <260371.patch.75bc05018a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371#discussion_r1644654362
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtcqs/package.nix b/pkgs/by-name/rt/rtcqs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-DfeV9kGhdMf6hZ1iNJ0L3HUn7m8c1gRK5cjtJNUAvJI=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> +  propagatedBuildInputs = [ tk ] ++ (with python3.pkgs; [ pysimplegui ]);

```suggestion
  dependencies = with python3.pkgs; [ tkinter pysimplegui ]);
```

(I'm not very sure about `python3Packages.tkinter`)
