From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Wed, 19 Jul 2023 22:07:43 +0000
Message-ID: <244417.rc1268724200@nixpkgs.nixlore.dev>
In-Reply-To: <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.patch.93c75661b79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1268724200
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "radicle-dev";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-LS6zYpMg0LanRL2M8ioGG8Ys07TPT/3hP7geEGehwxg=";
> +    repo = "heartwood";
> +    rev = "b27313bc5c703c8a25343176c620c8652b815abc";

How do we know that this is the correct commit for 0.8.0? The repo has [no tags](https://github.com/radicle-dev/heartwood/tags), [the commit](https://github.com/radicle-dev/heartwood/commit/b27313bc5c703c8a25343176c620c8652b815abc) doesn't indicate anything, am I missing sth?

At least, downloading the latest binary release from https://files.radicle.xyz/latest/ and running it yields
```console
 $ ./rad --version
rad 0.8.0 (b27313b)
```
but the same is true for the previous commit from https://files.radicle.xyz/eb701be033610992ed0a1a845e4ab9098dbd53bd
```console
 $ ./rad --version
rad 0.8.0 (eb701be)
```

We should probably at least adapt the `version` as mentioned [here](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming):
> If a package is a commit from a repository without a version assigned, then the `version` attribute *should* be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date *must* be in `"YYYY-MM-DD"` format.

So in the case here, it would be `0.8.0-unstable-2023-07-12`.
