From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Evolution with plugins
Date: Mon, 13 Jul 2020 01:49:58 +0000
Message-ID: <92775.rc453395683@nixpkgs.nixlore.dev>
In-Reply-To: <92775.patch.06c994f26448@nixpkgs.nixlore.dev>
References: <92775@nixpkgs.nixlore.dev> <92775.patch.06c994f26448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92775#discussion_r453395683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    libxml2
> +    ninja
> +    pkgconfig
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    adwaita-icon-theme

You will need to use these as `gnome3.adwaita-icon-theme`, otherwise overriding the canonical location of adwaita in overlays will not have an effect on evolution.
