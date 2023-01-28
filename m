From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.redshift-connector: init at 2.0.910
Date: Sat, 28 Jan 2023 19:13:33 +0000
Message-ID: <213053.rc1089796858@nixpkgs.nixlore.dev>
In-Reply-To: <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
References: <213053@nixpkgs.nixlore.dev> <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213053#discussion_r1089796858
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "2.0.910";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "amazon-redshift-python-driver";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

To prevent tag/branch confusion.
