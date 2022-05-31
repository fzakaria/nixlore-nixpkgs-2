From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 14:57:45 +0000
Message-ID: <175335.rc885747491@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885712732@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885712732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885747491
X-GitHub-Login: wyndon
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

Your suggestion doesn't work.
```console
error: builder for '/nix/store/alnflgddylwzbbcpjrd3dqcwl7rqs223-lokinet-0.9.9.drv' failed with exit code 1;
       last 10 log lines:
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/include/lokimq/hex.h
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/include/lokimq/lokimq.h
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/include/lokimq/message.h
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/include/lokimq/variant.h
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/include/lokimq/version.h
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/lib/pkgconfig/liblokimq.pc
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/lib/liblokinet.so
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/bin/lokinet
       > -- Installing: /nix/store/b1fr6fklilrmcpqbd3bfwcd4cagjy21i-lokinet-0.9.9/bin/lokinet-vpn
       > cp: cannot stat 'contrib/bootstrap/mainnet.signed': No such file or directory
       For full logs, run 'nix log /nix/store/alnflgddylwzbbcpjrd3dqcwl7rqs223-lokinet-0.9.9.drv'.
```
