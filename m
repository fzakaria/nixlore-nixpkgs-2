From: "mktip" <mktip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 09:37:07 +0000
Message-ID: <196149.rc996837899@nixpkgs.nixlore.dev>
In-Reply-To: <196149.rc996830492@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.rc996830492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r996837899
X-GitHub-Login: mktip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "2.6";
> +    sha256 = "sha256-pcY2PXiOazKAi8mAAbmftXDae01fcUw/u9JPOHQVclI=";
> +  };
> +
> +  subPackage=".";
> +  vendorHash = "sha256-rF1Hu4Pf9AF2MTx4GAPmzSn0M38uTxPS1bsAkO23SdI=";
> +
> +  buildInputs = [ less ];

If I understood it correctly buildInputs are the runtime requirements in a sense? If not then I'll remove it, if yes then I found the following in the application I'm packaging (they seem to use `less` behind the scenes)

https://github.com/bensadeh/circumflex/blob/4af60b5e88c61ebd265bcb2353a61aac8900afbf/cli/cli.go#L32
