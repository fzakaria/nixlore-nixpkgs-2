From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 30 Nov 2021 10:22:20 +0000
Message-ID: <140669.rc759133139@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.a76c41e55f02@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.a76c41e55f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r759133139
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -161,6 +180,86 @@ sub fingerprintUnit {
> [...]
> +    my ($name) = @_;
> +    if (index($activeContainersOut, $name) != -1) {
> +        return 1;
> +    }
> +    return 0;
> +}
> +
> +my @currentNspawnUnits = glob("/etc/systemd/nspawn/*.nspawn");

Can you try to move new stuff to functions rather than introducing more global variables?
I think it was a bad idea to not have everything scoped in functions in the first place.
