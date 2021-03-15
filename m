From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: services.{openiscsi, target}, boot.iscsi-initiator: init
Date: Mon, 15 Mar 2021 18:10:35 +0000
Message-ID: <115590.rc594572370@nixpkgs.nixlore.dev>
In-Reply-To: <115590.patch.47598c476ad8@nixpkgs.nixlore.dev>
References: <115590@nixpkgs.nixlore.dev> <115590.patch.47598c476ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115590#discussion_r594572370
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iscsi/root-initiator.nix b/nixos/modules/services/networking/iscsi/root-initiator.nix
> @@ -0,0 +1,173 @@
> [...]
> +          cat "$extraUtils/etc/iscsi/iscsid.fragment.conf"
> +          printf "\n"
> +          ${optionalString cfg.loginAll ''echo "node.startup = automatic"''}
> +          ${extraCfgDumper}
> +        ) > /etc/iscsi/iscsid.conf
> +
> +        iscsid -f -n -d ${toString cfg.logLevel} &
> +        iscsiadm --mode discoverydb --type sendtargets --portal ${cfg.discoverPortal} --discover -d 9

debug level here
