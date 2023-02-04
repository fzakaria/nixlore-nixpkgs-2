From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: 3.5.6 -> 3.5.7
Date: Sat, 04 Feb 2023 21:10:41 +0000
Message-ID: <214554.rc1096586716@nixpkgs.nixlore.dev>
In-Reply-To: <214554.patch.afa39c7d6694@nixpkgs.nixlore.dev>
References: <214554@nixpkgs.nixlore.dev> <214554.patch.afa39c7d6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214554#discussion_r1096586716
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
> @@ -25,12 +25,12 @@ let
> [...]
> +    vendorHash = "sha256-w/aWrQF/PAWTGMFUcpHiiDef6cvLLdYP06iwBdxrGkQ=";
>  
>      modRoot = "./server";
>  
> -    postBuild = ''
> -      mv $GOPATH/bin/{server,etcd}
> +    postInstall = ''
> +      mv $out/bin/{server,etcd}

```suggestion
    preInstall = ''
      mv $GOPATH/bin/{server,etcd}
```
