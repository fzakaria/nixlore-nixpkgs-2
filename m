From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sun, 05 Dec 2021 21:24:32 +0000
Message-ID: <148637.rc762617423@nixpkgs.nixlore.dev>
In-Reply-To: <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r762617423
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -532,6 +532,34 @@ let
>              '';
>            });
>  
> +        createGreDevice = n: v: nameValuePair "${n}-netdev"
> +          (let
> +            deps = deviceDependency v.dev;
> +            greType = if v.type == "tun" then "gre" else "gretap";

this expression is duplicated a few times. you could add it to the option definition to have the option checked against the declared type, but stored for later use as though this expression had always been applied to it first.
```nix
  apply = v: if v == "tun" then "gre" else "gretap";
```
