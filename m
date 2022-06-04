From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 12:53:21 +0000
Message-ID: <162808.rc889527433@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889527433
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +    security.pki.certificateFiles = [ certs.ca.cert ];
> +
> +    services.dnsmasq = {
> +      enable = true;
> +      extraConfig = ''
> +        selfmx
> +      '';
> +    };

```suggestion
    # Use dnsmasq to resolve MX records for hosts defined in /etc/hosts
    services.dnsmasq = {
      enable = true;
      extraConfig = ''
        selfmx
      '';
    };
```
