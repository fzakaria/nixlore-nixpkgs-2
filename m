From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popura: init at 0.4.6
Date: Sun, 27 Nov 2022 04:42:01 +0000
Message-ID: <203186.rc1032865916@nixpkgs.nixlore.dev>
In-Reply-To: <203186.patch.fa3bdfc956f7@nixpkgs.nixlore.dev>
References: <203186@nixpkgs.nixlore.dev> <203186.patch.fa3bdfc956f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203186#discussion_r1032865916
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/popura/default.nix b/pkgs/tools/networking/popura/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "${pname}-network";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-iCu6/vD4vgn7aGdwK+OB8ib/QwUwoFuxDUs7vqbTZQc=";
> +  };
> +
> +  vendorHash = "sha256-9lQC35yt1S2uch3qgwNfa/1FHy+Qi1D5Jo7DWNMgU9w=";
> +

this is so `yggdrasil -version` works

```suggestion

  ldflags = let pkgSrc = "github.com/yggdrasil-network/yggdrasil-go/src/version"; in [
    "-s"
    "-w"
    "-X=${pkgSrc}.buildName=yggdrasil"
    "-X=${pkgSrc}.buildVersion=${version}"
  ];

```
