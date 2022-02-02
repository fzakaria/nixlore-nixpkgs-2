From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: 1.2 -> 2.0
Date: Wed, 02 Feb 2022 09:44:45 +0000
Message-ID: <157761.rc797427411@nixpkgs.nixlore.dev>
In-Reply-To: <157761.patch.653a3e4ed053@nixpkgs.nixlore.dev>
References: <157761@nixpkgs.nixlore.dev> <157761.patch.653a3e4ed053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157761#discussion_r797427411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/amazon-ec2-utils/default.nix b/pkgs/tools/admin/amazon-ec2-utils/default.nix
> @@ -2,36 +2,56 @@
> [...]
> +    install -Dm644 -t $out/lib/udev/rules.d/ 51-ec2-xen-vbd-devices.rules
> +    install -Dm644 -t $out/lib/udev/rules.d/ 53-ec2-read-ahead-kb.rules
> +    install -Dm644 -t $out/lib/udev/rules.d/ 70-ec2-nvme-devices.rules
> +
> +    # Install 60-cdrom_id.rules to /etc rather than %{_udevrulesdir}
> +    # because it is intended as an override of a systemd-provided rules
> +    # file:
> +    install -Dm644 -t $out/etc/udev/rules.d/ 60-cdrom_id.rules

This could also be moved to the udev output.
