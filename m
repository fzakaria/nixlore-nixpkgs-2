From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira: init at 0.3.3
Date: Thu, 08 Jun 2023 13:31:23 +0000
Message-ID: <236648.rc1223048801@nixpkgs.nixlore.dev>
In-Reply-To: <236648.patch.584b622eae35@nixpkgs.nixlore.dev>
References: <236648@nixpkgs.nixlore.dev> <236648.patch.584b622eae35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236648#discussion_r1223048801
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/phira/default.nix b/pkgs/games/phira/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "TeamFlos";
> +    repo = pname;
> +    rev = "666797936a05743c4e2c45646a7873381210590c";
> +    hash = "sha256-JxsZ4UAvYtu5X7qGFLSsi1FgRQ0bpeVDquad4F0Cdsc=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

this wouldn't work since it requires IFD, please vendor `Cargo.lock` instead

```suggestion
    lockFile = ./Cargo.lock;
```
