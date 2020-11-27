From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: fix python plugin usage
Date: Fri, 27 Nov 2020 09:03:25 +0000
Message-ID: <100642.rc531466096@nixpkgs.nixlore.dev>
In-Reply-To: <100642.patch.1eae217a5ff2@nixpkgs.nixlore.dev>
References: <100642@nixpkgs.nixlore.dev> <100642.patch.1eae217a5ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100642#discussion_r531466096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
> @@ -20,22 +20,31 @@ stdenv.mkDerivation rec {
> [...]
> -    python3 python3Packages.pygobject3
> +    python3
>      notmuch boost gsettings-desktop-schemas gnome3.adwaita-icon-theme
>      glib-networking protobuf
> -   ] ++ (if vim == null then [] else [ vim ]);
> +  ] ++ (if vim == null then [] else [ vim ]);
> +
> +  enableParallelBuilding = true;

cmake does this automatically.

```suggestion
```
