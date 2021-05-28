From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Fri, 28 May 2021 20:44:42 +0000
Message-ID: <119856.rc641806706@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.d944fb4a19bc@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.d944fb4a19bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r641806706
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +      wantedBy = [ "sshd.service" ];
> +      before = [ "sshd.service" ];
> +
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +
> +      path  = [ pkgs.coreutils pkgs.curl ];

Should this service be enabled only on the very first profile? I wonder if this should be part of the -user config.
