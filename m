From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 12:22:18 +0000
Message-ID: <121896.rc627368658@nixpkgs.nixlore.dev>
In-Reply-To: <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev> <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627368658
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -541,4 +541,31 @@ rec {
> [...]
> +   *   version = "2.5";
> +   * };
> +   */
> +  testVersion =
> +    { package,
> +      command ? "${package.pname or package.name} --version",
> +      version ? package.version,
> +    }: runCommand "test-version" { buildInputs = [ package ]; meta.timeout = 60; } ''

```suggestion
    }: runCommand "test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
```

`buildInputs` is for components (linking etc) and not for running. With cross compilation and in the future with `strictDeps`, these components will not be added to `PATH`.

@Ericson2314 do you think it's feasible to send this to a remote builder in case of cross compilation? Do we an attribute à la `pkgs.buildPackages` for this purpose? (I've tried `hostP{ackages,*}`, `remoteP*`, `testP*`)

You'd need a remote builder, but that's better than not being able to run this at all.
