From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/make-disk-image: fix contents dir paths
Date: Sat, 15 Apr 2023 17:24:53 +0000
Message-ID: <226214.rc1167590417@nixpkgs.nixlore.dev>
In-Reply-To: <226214.patch.a711e445cc05@nixpkgs.nixlore.dev>
References: <226214@nixpkgs.nixlore.dev> <226214.patch.a711e445cc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226214#discussion_r1167590417
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
> @@ -59,7 +62,11 @@ with pkgs.lib;
>          )
>  
>          machine = create_machine({"startCommand": start_command})
> -      '' + script;
> +        try:
> +      '' + indentLines(script) + ''

```suggestion
      '' + indentLines script + ''
```
