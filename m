From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chisel: add release
Date: Sat, 30 Jan 2021 01:44:35 +0000
Message-ID: <111201.rc567177414@nixpkgs.nixlore.dev>
In-Reply-To: <111201.patch.68f9d0ee2725@nixpkgs.nixlore.dev>
References: <111201@nixpkgs.nixlore.dev> <111201.patch.68f9d0ee2725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111201#discussion_r567177414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/chisel/default.nix b/pkgs/tools/networking/chisel/default.nix
> @@ -17,6 +17,8 @@ buildGoModule rec {
>  
>    vendorSha256 = "01wh8fn76jn8hnf7gj759k8dwqrr0p36xmsxfc8dayzinpl10fqv";
>  
> +  buildFlagsArray = [ "-ldflags=-X github.com/jpillora/chisel/share.BuildVersion=${version}" ];

```suggestion
  buildFlagsArray = [ "-ldflags=-s -w -X github.com/jpillora/chisel/share.BuildVersion=${version}" ];
```
