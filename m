From: "lambda-mike" <lambda-mike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests hostname fix
Date: Sat, 30 Sep 2023 15:13:24 +0000
Message-ID: <258199.rc1341973192@nixpkgs.nixlore.dev>
In-Reply-To: <258199.rc1341968843@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev> <258199.rc1341968843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199#discussion_r1341973192
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
> @@ -39,9 +38,13 @@ let
> [...]
>  
> +        # This is returned by net tools (hostname, domainname) when domain is missing
> +        emptyDomainNamePlaceholder="(none)"
> +
>          # The FQDN, domain name, and hostname detection should work as expected:
> -        assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
> -        assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
> +        assert "${hostName}" == machine.succeed("hostname").strip()

When you enter a fresh NixOS VM and run these commands, this is what I get:
![2023-09-30-170941_298x199_scrot](https://github.com/NixOS/nixpkgs/assets/61136584/03b836ff-6117-44ce-93ce-009d5711346a)
Which is a different behaviour to what used to be in the tests assertions.
