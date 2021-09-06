From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nix.sshServe: add write option
Date: Mon, 06 Sep 2021 13:46:36 +0000
Message-ID: <136703.rc702914474@nixpkgs.nixlore.dev>
In-Reply-To: <136703.patch.985354057d69@nixpkgs.nixlore.dev>
References: <136703@nixpkgs.nixlore.dev> <136703.patch.985354057d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136703#discussion_r702914474
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
> @@ -3,9 +3,12 @@
> [...]
> -        then "nix-store --serve"
> -      else "nix-daemon --stdio";
> +      if cfg.protocol == "ssh" && cfg.write == true
> +        then "nix-store --serve --write"
> +      else
> +        if cfg.protocol == "ssh"
> +          then "nix-store --serve"
> +        else "nix-daemon --stdio";

```suggestion
      if cfg.protocol == "ssh"
        then "nix-store --serve ${lib.optionalString cfg.write "--write"}"
        else "nix-daemon --stdio";
```
