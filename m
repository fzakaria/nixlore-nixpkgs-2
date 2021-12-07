From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datefmt: init at 0.2.1
Date: Tue, 07 Dec 2021 12:52:51 +0000
Message-ID: <148822.rc763962799@nixpkgs.nixlore.dev>
In-Reply-To: <148822.patch.e102ec2c5de2@nixpkgs.nixlore.dev>
References: <148822@nixpkgs.nixlore.dev> <148822.patch.e102ec2c5de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148822#discussion_r763962799
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/datefmt/default.nix b/pkgs/tools/misc/datefmt/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://cdn.jb55.com/tarballs/datefmt/datefmt-${version}.tar.gz";
> +    sha256 = "5d5e765380afe39eb39d48f752aed748b57dfd843a4947b2a6d18ab9b5e68092";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +

You could add `testVersion` (implemented in pkgs/build-support/trivial-builders.nix) with `datefmt, testVersion` in scope:
```
passthru.tests = testVersion { package = datefmt; };
```
