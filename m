From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 06:05:54 +0000
Message-ID: <151909.rc774887826@nixpkgs.nixlore.dev>
In-Reply-To: <151909.patch.2222081b7537@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.patch.2222081b7537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r774887826
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -1,90 +1,280 @@
> [...]
> +      "--config=mkl_open_source_only"
> +    ];
> +
> +    fetchAttrs = {
> +      sha256 = if cudaSupport then
> +        "0zzlwk25wsn6d0514hks7q1zcl6iybvpyrafsdgk7ykbays51l8c"
> +      else
> +        "1j94wxfx4cnql10cplykh7x0xpsp1jvg7275g5haryfxi7qkr2wg";

```suggestion
      sha256 =
        if cudaSupport then
          "0zzlwk25wsn6d0514hks7q1zcl6iybvpyrafsdgk7ykbays51l8c"
        else
          "1j94wxfx4cnql10cplykh7x0xpsp1jvg7275g5haryfxi7qkr2wg";
```
nixpkgs-fmt.

Also where do these hashes come from? What are they hashes of exactly?
