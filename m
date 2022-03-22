From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.greTunnels: Add ttl option
Date: Tue, 22 Mar 2022 17:07:22 +0000
Message-ID: <165285.rc832421928@nixpkgs.nixlore.dev>
In-Reply-To: <165285.patch.19bb72c07070@nixpkgs.nixlore.dev>
References: <165285@nixpkgs.nixlore.dev> <165285.patch.19bb72c07070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165285#discussion_r832421928
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -535,6 +535,7 @@ let
>          createGreDevice = n: v: nameValuePair "${n}-netdev"
>            (let
>              deps = deviceDependency v.dev;
> +            ttlarg = if (builtins.substring 0 3 v.type) == "ip6" then "hoplimit" else "ttl";

```suggestion
            ttlarg = if lib.hasPrefix "ip6" v.type then "hoplimit" else "ttl";
```
