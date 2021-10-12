From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Tue, 12 Oct 2021 20:02:12 +0000
Message-ID: <122562.rc727457174@nixpkgs.nixlore.dev>
In-Reply-To: <122562.rc692939805@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.rc692939805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r727457174
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/color/default.nix b/pkgs/development/ocaml-modules/color/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildDunePackage rec {
> +  pname = "color";
> +  version = "0.2.0";
> +
> +  useDune2 = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/anuragsoni/${pname}/releases/download/${version}/color-${version}.tbz";

> Is there a reason we cannot fetch the git repository instead of the release archive? If so, please document it.

There's a release tarball that was uploaded explicitly, so it may be different from a snapshot of the repo

> As an aside: I personally prefer not to use pname in the source definition since the package name and the repository name might not change together. 

I agree! Done
