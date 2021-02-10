From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscryptctl: init at 1.0.0
Date: Wed, 10 Feb 2021 13:21:34 +0000
Message-ID: <112651.rc573720585@nixpkgs.nixlore.dev>
In-Reply-To: <112651.patch.713db34635ae@nixpkgs.nixlore.dev>
References: <112651@nixpkgs.nixlore.dev> <112651.patch.713db34635ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112651#discussion_r573720585
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fscryptctl/legacy.nix b/pkgs/os-specific/linux/fscryptctl/legacy.nix
> @@ -0,0 +1,51 @@
> [...]
> +      As fscryptctl is intended for advanced users, you should read the kernel
> +      documentation for filesystem encryption before using fscryptctl.
> +    '';
> +    inherit (src.meta) homepage;
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ primeos ];
> +    knownVulnerabilities = [ ''

I used `knownVulnerabilities` because #109407 isn't ready yet and "the v1 encryption policies can be insecure".
This is a bit of a stretch but IMO it's still the best approach.
