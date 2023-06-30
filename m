From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: init at 0.4.3
Date: Fri, 30 Jun 2023 16:25:08 +0000
Message-ID: <238657.rc1248062132@nixpkgs.nixlore.dev>
In-Reply-To: <238657.patch.b1c681c99f9d@nixpkgs.nixlore.dev>
References: <238657@nixpkgs.nixlore.dev> <238657.patch.b1c681c99f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238657#discussion_r1248062132
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "leonerd";
> +    repo = "libtickit";
> +    rev = "v${version}";
> +    hash = "sha256-QCrym8g5J1qwsFpU/PB8zZIWdM3YzOySknISSbQE4Sc=";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

```suggestion
  makeFlags = [
    "PREFIX=$(out)"
    "LIBTOOL=${lib.getExe libtool}"
  ];
```
It seems to try to run `glibtool` and it fails on darwin.
https://github.com/leonerd/libtickit/blob/5d006987078515f0768259856abc9aad20551d76/Makefile#L1-L2
