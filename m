From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfio: init at 3.8
Date: Thu, 21 Jan 2021 15:10:38 +0000
Message-ID: <110322.rc561956699@nixpkgs.nixlore.dev>
In-Reply-To: <110322.patch.27e5228d5f1d@nixpkgs.nixlore.dev>
References: <110322@nixpkgs.nixlore.dev> <110322.patch.27e5228d5f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110322#discussion_r561956699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/elfio/default.nix b/pkgs/development/libraries/elfio/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "serge1";
> +    repo = "ELFIO";
> +    rev = "Release_${version}";
> +    sha256 = "1h6q4nf19wpgzrz0wycl60s200r642jv41k1ffmqncgf92qy4yyv";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

```suggestion
```

Please never overwrite phases. This breaks many of the hooks used inside nixpkgs.
