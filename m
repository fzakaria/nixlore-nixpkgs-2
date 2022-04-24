From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 22:04:19 +0000
Message-ID: <170113.rc857184516@nixpkgs.nixlore.dev>
In-Reply-To: <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857184516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "1.9.9";
> +
> +  postPatch = ''
> +    # Removing unecessary build dependency
> +    substituteInPlace python/setup.py --replace "'pytest-runner'," ""
> +
> +    # Fixing bug: This MINSIGSTKSZ is nowhere to be found inside the code base, so I removed this expression
> +    substituteInPlace external/catch2/catch/catch.hpp --replace "32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ" 32768

```suggestion
    substituteInPlace external/catch2/catch/catch.hpp --replace "32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ" "32768"
```
