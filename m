From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 14:28:06 +0000
Message-ID: <175335.rc885712732@nixpkgs.nixlore.dev>
In-Reply-To: <175335.patch.461bdf0a7abd@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.patch.461bdf0a7abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885712732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  # copy bootstrap files
> +  # see https://github.com/oxen-io/lokinet/issues/1765#issuecomment-938208774
> +  postInstall = ''
> +    mkdir -p $out/share/testnet
> +    cp $src/contrib/bootstrap/mainnet.signed $out/share/bootstrap.signed
> +    cp $src/contrib/bootstrap/testnet.signed $out/share/testnet/bootstrap.signed

```suggestion
    cp contrib/bootstrap/mainnet.signed $out/share/bootstrap.signed
    cp contrib/bootstrap/testnet.signed $out/share/testnet/bootstrap.signed
```
Since we should be still in that directory.
