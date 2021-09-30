From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hledger-check-fancyassertions: init at 1.23
Date: Thu, 30 Sep 2021 09:15:13 +0000
Message-ID: <139534.rc719216460@nixpkgs.nixlore.dev>
In-Reply-To: <139534.patch.0ec6fc72a0cc@nixpkgs.nixlore.dev>
References: <139534@nixpkgs.nixlore.dev> <139534.patch.0ec6fc72a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139534#discussion_r719216460
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/hledger-check-fancyassertions/default.nix b/pkgs/applications/office/hledger-check-fancyassertions/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "1.23";
> +
> +  src = fetchurl {
> +    url = "https://raw.githubusercontent.com/simonmichael/hledger/hledger-lib-${version}/bin/hledger-check-fancyassertions.hs";
> +    sha256 = "08p2din1j7l4c29ipn68k8vvs3ys004iy8a3zf318lzby4h04h0n";
> +  };
> +
> +  dontUnpack = true;

Another phase that easily can be saved.

```suggestion
  dontUnpack = true;
  dontBuild = true;
```
