From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 01 Sep 2023 08:45:35 +0000
Message-ID: <237439.rc1312755506@nixpkgs.nixlore.dev>
In-Reply-To: <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.patch.f6467c357419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1312755506
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -0,0 +1,107 @@
> [...]
> +But if the package needs e.g. `pkgs.libbar_2` instead, you can change the default `libbar` attribute argument by adding a definition as follows to [`pkgs/top-level/all-packages.nix`](../top-level/all-packages.nix):
> +```nix
> +libfoo = callPackage ../by-name/so/somePackage/package.nix {
> +  libbar = libbar_2;
> +};
> +```
> +
> +This allows maintaining the same `.override { libbar = ...; }` interface for package consumers.

The suspense was killing me.

````suggestion

Some packages need e.g. a specific version. In order to keep the same interface for `.override`, it is preferable to use a generic parameter name like `libbar` and pass a suitable value for it in [`pkgs/top-level/all-packages.nix`](../top-level/all-packages.nix):
```nix
libfoo = callPackage ../by-name/so/somePackage/package.nix {
  libbar = libbar_2;
};
```
````
