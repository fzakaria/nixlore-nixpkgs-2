From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yj: 4.0.0 -> 5.0.0
Date: Wed, 23 Dec 2020 20:02:29 +0000
Message-ID: <107484.rc548190927@nixpkgs.nixlore.dev>
In-Reply-To: <107484.patch.2a9b003ca794@nixpkgs.nixlore.dev>
References: <107484@nixpkgs.nixlore.dev> <107484.patch.2a9b003ca794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107484#discussion_r548190927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yj/default.nix b/pkgs/development/tools/yj/default.nix
> @@ -1,20 +1,20 @@
> [...]
> -    sha256 = "04irphzs6hp9hvyski29ad29ga1kis3h8bw7jqvmy2c2rkrrsh7x";
> +    sha256 = "0bnb88wfm2vagh4yb1h9xhp3045ga0b6a77n3j2z5b4mvwshx5dr";
>    };
>  
> -  goDeps = ./deps.nix;
> +  vendorSha256 = "0y0n9fsb85qlpf9slwsxzarmfi98asa4x04qp2r8pagl28l0i8wv";
> +
> +  buildFlagsArray = [ "-ldflags=-X main.Version=${version}" ];

```suggestion
  buildFlagsArray = [ "-ldflags=-s -w -X main.Version=${version}" ];
```
