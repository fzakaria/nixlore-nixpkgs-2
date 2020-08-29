From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somafm-cli: init at 0.3.1
Date: Sat, 29 Aug 2020 09:46:46 +0000
Message-ID: <96388.rc479631984@nixpkgs.nixlore.dev>
In-Reply-To: <96388.patch.6f2fa2a7fb24@nixpkgs.nixlore.dev>
References: <96388@nixpkgs.nixlore.dev> <96388.patch.6f2fa2a7fb24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96388#discussion_r479631984
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/somafm-cli/default.nix b/pkgs/tools/misc/somafm-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1h5p9qsczgfr450sklh2vkllcpzb7nicbs8ciyvkavh3d7hds0yy";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper rsync ];
> +
> +  installPhase = ''
> +    make bindir=$out/bin install

```suggestion
    install -m0755 -D src/somafm $out/bin/somafm
```
