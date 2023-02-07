From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcfflasher: init at 4.0.3-beta
Date: Tue, 07 Feb 2023 21:03:03 +0000
Message-ID: <215149.rc1099236652@nixpkgs.nixlore.dev>
In-Reply-To: <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
References: <215149@nixpkgs.nixlore.dev> <215149.patch.a5b2cf49b93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215149#discussion_r1099236652
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcfflasher/default.nix b/pkgs/applications/misc/gcfflasher/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dresden-elektronik";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-m+iDBfsHo+PLYd3K8JaKwhIXcnj+Q8w7gIgmHp+0plk=";
> +  };
> +
> +  nativeBuildInputs = with pkgs; [ gcc pkg-config libgpiod ];

```suggestion
  nativeBuildInputs = [
    pkg-config
  ];
  
  buildInputs = [
    libgpiod
  ];
```

Here are my thoughts about this suggestion:
- the compiler is always part of the stdenv you are consuming
- libraries are likely needed at runtime, so they should be in `buildInputs` instead
- don't import dependencies from `pkgs`, mention them as explicit function arguments
- expand lists to one item per line, so future changes will less noisy
