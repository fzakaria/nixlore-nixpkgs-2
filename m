From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 01 Sep 2023 15:21:51 +0000
Message-ID: <237439.rc1313176065@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1312755506@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1312755506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1313176065
X-GitHub-Login: infinisil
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

Reworded a bit, but that's a good point yes :smile: [diff](https://github.com/NixOS/nixpkgs/compare/4d49c6b94cc40b4ae1afab8eb33c4f78ef9122cd..ebea45378c8d4bd2efdee343c3422509f64ca7b3#diff-a8563497765f3c15777f4e7ebdfa64a8d7ac5fa696f5e1b141bd38545d242a46L61-L69)
