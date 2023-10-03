From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests hostname fix
Date: Tue, 03 Oct 2023 23:07:29 +0000
Message-ID: <258199.rc1344855939@nixpkgs.nixlore.dev>
In-Reply-To: <258199.rc1341968843@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev> <258199.rc1341968843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199#discussion_r1344855939
X-GitHub-Login: RaitoBezarius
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

--fqdn still exist but this is *broken* in NixOS and should be fixed, the test should not be modified to hack this.
