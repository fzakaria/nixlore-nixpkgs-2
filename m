From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Wed, 08 Jul 2020 20:06:55 +0000
Message-ID: <91504.rc451796067@nixpkgs.nixlore.dev>
In-Reply-To: <91504.rc450425475@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.rc450425475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r451796067
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    evolution-data-server gnome3.evolution
> +    sqlite libgdata
> +    gtk3 webkitgtk
> +  ];
> +
> +  # Building with libmspack as reccommended: https://wiki.gnome.org/Apps/Evolution/Building#Build_evolution-ews
> +  cmakeFlags = [
> +    "-DWITH_MSPACK=ON"

Right, it does not build:

```
-- Checking for module 'libmspack>=0.4'
--   No package 'libmspack' found
```

Could you add the dependency?
