From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcimem: init at unstable-2018-08-29
Date: Sat, 02 Jan 2021 22:59:56 +0000
Message-ID: <108267.rc550930513@nixpkgs.nixlore.dev>
In-Reply-To: <108267.patch.fac1372074a8@nixpkgs.nixlore.dev>
References: <108267@nixpkgs.nixlore.dev> <108267.patch.fac1372074a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108267#discussion_r550930513
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pcimem/default.nix b/pkgs/os-specific/linux/pcimem/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  commit = "09724edb1783a98da2b7ae53c5aaa87493aabc9b";
> +
> +  src = fetchurl {
> +    urls = [
> +      "https://github.com/billfarrow/pcimem/archive/${commit}.tar.gz"
> +    ];
> +    sha256 = "0p7gxg3kqx3zsykmixy9zla8yvf3x8qdm0s7rcs6anvzcxpsi3rb";
> +  };

```suggestion
  version = "unstable-2018-08-29";

  src = fetchFromGitHub {
    owner = "billfarrow"
    repo = pname;
    rev = "09724edb1783a98da2b7ae53c5aaa87493aabc9b";
    sha256 = "TODO";
  };
```
