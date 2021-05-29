From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 29 May 2021 11:26:33 +0000
Message-ID: <119856.rc641926611@nixpkgs.nixlore.dev>
In-Reply-To: <119856.rc641806706@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.rc641806706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r641926611
X-GitHub-Login: ilian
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

The idea here is that the service is executed at least once before the initial ssh connection. This service does indeed need to only run once, since the ssh keys can't be modified in OCI after creating the instance AFAIK.
It should indeed be enabled only for the first profile. The user is allowed to change the system configuration to not include the `fetch-ssh-keys` service, since all ssh keys should be present in `/root/.ssh/authorized_keys` by then, hence this service is not included in `oci-config-user.nix`.
