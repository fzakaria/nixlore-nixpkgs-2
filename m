From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomsocks: fix build tag
Date: Sun, 14 May 2023 21:12:07 +0000
Message-ID: <230615.rc1193210009@nixpkgs.nixlore.dev>
In-Reply-To: <230615.patch.211f15a271fe@nixpkgs.nixlore.dev>
References: <230615@nixpkgs.nixlore.dev> <230615.patch.211f15a271fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230615#discussion_r1193210009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phantomsocks/default.nix b/pkgs/tools/networking/phantomsocks/default.nix
> @@ -16,6 +24,17 @@ buildGoModule rec {
> [...]
> +  ];
> +  # We need libpcap to build pcap version. #TODO Not found pcap.h when use nativeBuildInputs, but AUR can use in makedepends.
> +  buildInputs = [ ]
> +    ++ lib.optionals pcap [ libpcap ];
> +  tags = [ ]
> +    ++ lib.optionals pcap [ "pcap" ]
> +    ++ lib.optionals rawsocket [ "rawsocket" ]
> +    ++ lib.optionals windivert [ "windivert" ];

```suggestion
  buildInputs = lib.optional withCcap libpcap;
  tags = lib.optional withPcap "pcap"
    ++ lib.optional withRawsocket "rawsocket";
```
libraries go to buildInputs, thats not a todo
