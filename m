From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Mon, 06 Jul 2020 19:09:27 +0000
Message-ID: <91504.rc450425475@nixpkgs.nixlore.dev>
In-Reply-To: <91504.patch.150aa2cba3cf@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.patch.150aa2cba3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r450425475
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

This should be on by default IIUC: https://gitlab.gnome.org/GNOME/evolution-ews/-/blob/ad2d6373b8b6c3b83790ceb454256b6547256455/CMakeLists.txt#L149

But I wonder how it can build without `libmspack` being added to deps.
