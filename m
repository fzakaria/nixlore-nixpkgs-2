From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Tue, 01 Mar 2022 14:56:53 +0000
Message-ID: <161158.rc816846232@nixpkgs.nixlore.dev>
In-Reply-To: <161158.patch.12371a51e647@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.patch.12371a51e647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r816846232
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -17,6 +17,11 @@ rec {
>      isAarch32      = { cpu = { family = "arm"; bits = 32; }; };
>      isAarch64      = { cpu = { family = "arm"; bits = 64; }; };
>      isMips         = { cpu = { family = "mips"; }; };
> +    isMips32       = { cpu = { family = "mips"; bits = 32; }; };
> +    isMips64       = { cpu = { family = "mips"; bits = 64; }; };
> +    isMips64n32    = { cpu = { family = "mips"; }; abi = { abi = "n32"; }; };
> +    isMips64n64    =[{ cpu = { family = "mips"; }; abi = { abi = "64";  };  }
> +                     { cpu = { family = "mips"; bits = 64; }; abi = { name = "musl";  };  } ];

```suggestion
                     { cpu = { family = "mips"; bits = 64; };  } ];
```
do we need the Musl part? I wouldn't think we would want it?
