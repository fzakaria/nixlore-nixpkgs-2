From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests hostname fix
Date: Sat, 30 Sep 2023 14:29:19 +0000
Message-ID: <258199.rc1341968489@nixpkgs.nixlore.dev>
In-Reply-To: <258199.patch.976423b42ca3@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev> <258199.patch.976423b42ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199#discussion_r1341968489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
> @@ -39,9 +38,13 @@ let
>          # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
>          assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
>  
> +        # This is returned by net tools (hostname, domainname) when domain is missing
> +        emptyDomainNamePlaceholder="(none)"

```suggestion
```
