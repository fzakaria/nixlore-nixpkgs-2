From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Fri, 04 Feb 2022 12:28:32 +0000
Message-ID: <150837.rc799423437@nixpkgs.nixlore.dev>
In-Reply-To: <150837.patch.c3f278bfba45@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev> <150837.patch.c3f278bfba45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#discussion_r799423437
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-guest-configs/default.nix b/pkgs/tools/virtualization/google-guest-configs/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    sed -i \
> +      -e 's,/bin/ipcalc,ipcalc,' \
> +      -e "/^PATH=/d" \
> +      $out/bin/google-dhclient-script
> +    sed -i \
> +      -e 's,/usr/sbin/nvme,${nvme-cli}/bin/nvme,' \
> +      $out/lib/udev/google_nvme_id

This will silently fail to substitute whenever those don't apply anymore.

Can this be changed to use a patch replacing the strings with @placeholders@, and `substituteAll`?

See https://github.com/NixOS/nixpkgs/commit/6b1937818e7f18ee7eac034cb9ccc84db0087dfc for an example.
