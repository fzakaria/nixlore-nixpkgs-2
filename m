From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbt-core: init at 1.4.4
Date: Sun, 02 Jul 2023 05:02:25 +0000
Message-ID: <220305.rc1249219835@nixpkgs.nixlore.dev>
In-Reply-To: <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
References: <220305@nixpkgs.nixlore.dev> <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220305#discussion_r1249219835
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dbt/default.nix b/pkgs/development/tools/dbt/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +      sha256 = "sha256-dbHGZWmewPH/zhuj13b3386AIVbyLnCnucjwtNfoD0I=";
> +    };
> +
> +    cargoDeps = rustPlatform.fetchCargoTarball {
> +      inherit src;
> +      name = "${pname}-${version}";
> +      sha256 = "sha256-COuFqMxgzPEldfdP9WTZjUq504bLF+qopZYfDQeWLzM=";
> +    };

Since https://github.com/NixOS/nixpkgs/pull/221716/commits/4329de1264ecb7cca8709dc1984b86beb11bcc4e, we will need to use `importCargoLock` because this project contains a git dependency. It will look something like:

```
cargoDeps = rustPlatform.importCargoLock {
  lockFile = ./Cargo.lock;
  outputHashes = {
    "tree-sitter-jinja2-0.1.0" = "sha256-...";
  };
};
```
where `./Cargo.lock` refers to a checked in Cargo.lock file.
