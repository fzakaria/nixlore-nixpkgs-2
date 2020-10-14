From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-packages: add functional-linear-algebra library at v0.1
Date: Wed, 14 Oct 2020 23:20:20 +0000
Message-ID: <100466.rc505059957@nixpkgs.nixlore.dev>
In-Reply-To: <100466.rc504641825@nixpkgs.nixlore.dev>
References: <100466@nixpkgs.nixlore.dev> <100466.rc504641825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100466#discussion_r505059957
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/fla/default.nix b/pkgs/development/libraries/agda/fla/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "functional-linear-algebra";
> +    owner = "ryanorendorff";
> +    rev = "v${version}";
> +    sha256 = "09ri3jmgp9jjwi1mzv4c3w6rvcmyx6spa2qxpwlcn0f4bmfva6wm";
> +  };
> +
> +in import src

Shoot, I was hoping!

I copied over the default file from the repository and updated the `src` field.

Also reran the test with the new name:

```
nix-build -E "with import ./. {}; pkgs.agda.withPackages (p: with p; [ functional-linear-algebra ])"
```
