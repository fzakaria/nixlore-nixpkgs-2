From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Wed, 10 Mar 2021 15:39:30 +0000
Message-ID: <115590.rc591630294@nixpkgs.nixlore.dev>
In-Reply-To: <115590.rc590709031@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.rc590709031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r591630294
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
> @@ -0,0 +1,136 @@
> [...]
> +        # oc
> +        cp -f $extraUtils/etc/hosts /etc/hosts
> +
> +        mkdir -p /etc/iscsi /run/lock/iscsi
> +        echo "InitiatorName=${cfg.name}" > /etc/iscsi/initiatorname.iscsi
> +        cp -f $extraUtils/etc/iscsid.conf /etc/iscsi/iscsid.conf
> +        ${optionalString cfg.loginAll ''echo "node.startup = automatic" >> /etc/iscsi/iscsid.conf''}
> +        iscsid -f -n -d 9 &

Good idea, I turned this in to a configurable option.
