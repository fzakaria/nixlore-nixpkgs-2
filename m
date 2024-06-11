From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtcqs: init at 0.6.2
Date: Tue, 11 Jun 2024 21:20:38 +0000
Message-ID: <260371.rc1635493431@nixpkgs.nixlore.dev>
In-Reply-To: <260371.patch.75bc05018a71@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev> <260371.patch.75bc05018a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371#discussion_r1635493431
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtcqs/package.nix b/pkgs/by-name/rt/rtcqs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-gxtomDuk+TVcjv3men5eJ9Rwma4R49Bc9qFpcYsrBcg=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> +  propagatedBuildInputs = with pkgs; [ tk ] ++ (with python3.pkgs; [ pysimplegui ]);

```suggestion
  propagatedBuildInputs = [ tk ] ++ (with python3.pkgs; [ pysimplegui ]);
```
