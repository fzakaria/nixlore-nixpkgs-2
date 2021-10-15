From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.system.boot.kernel: stronger constraints for kernelParam type
Date: Fri, 15 Oct 2021 20:50:03 +0000
Message-ID: <133625.rc730109167@nixpkgs.nixlore.dev>
In-Reply-To: <133625.rc730075580@nixpkgs.nixlore.dev>
References: <133625@nixpkgs.nixlore.dev> <133625.rc730075580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133625#discussion_r730109167
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -83,7 +83,10 @@ in
>      };
>  
>      boot.kernelParams = mkOption {
> -      type = types.listOf types.str;
> +      type = types.listOf (types.strMatching ''([^"[:space:]]*|"[^"]*")*'' // {

> you are right about the expression being off though, we only just noticed that the final `*` should either be `?` or dropped entirely

I would probably leave empty parameters be.

Also, you need multimatches for these:
```nix
test = f: (builtins.match ''([^"[:space:]]*|"[^"]*")*'' f) == [""]
test ''opt="someopt "otherstuff" some other thing "morestuff''
```

Also, there are no escape sequences in linux command line, so
```nix
test ''test="12 \"12''
```
is also valid
