From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Fri, 16 Jun 2023 02:37:23 +0000
Message-ID: <237915.rc1231718320@nixpkgs.nixlore.dev>
In-Reply-To: <237915.patch.a04b5cf56e0f@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev> <237915.patch.a04b5cf56e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#discussion_r1231718320
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -1,62 +1,77 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-OTmaJnxJsw0QLBBBHmerJjdBVqhLGuufzRUUBCm6ScU=";
> +  # We use fetch from Github because the Pypi is missing the tests
> +  src = fetchFromGitHub {
> +    owner = "altair-viz";
> +    repo = "${pname}";
> +    rev = "ed1d42dd5d9c689803e172d36a39d6db76aadeb9";

```suggestion
    rev = "refs/tags/v${version}";
```
