From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Wed, 02 Jun 2021 10:35:38 +0000
Message-ID: <119856.rc643833673@nixpkgs.nixlore.dev>
In-Reply-To: <119856.rc643168534@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.rc643168534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r643833673
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
> @@ -0,0 +1,49 @@
> [...]
> +            echo "Downloading authorized keys from Instance Metadata Service v2"
> +            curl -s -S -L \
> +              -H "Authorization: Bearer Oracle" \
> +              -o /root/.ssh/authorized_keys \
> +              http://169.254.169.254/opc/v2/instance/metadata/ssh_authorized_keys
> +            chmod 600 /root/.ssh/authorized_keys
> +          fi
> +        '';

Why should the chmod operation be retried?
