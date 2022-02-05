From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Sat, 05 Feb 2022 11:06:01 +0000
Message-ID: <150837.rc800046702@nixpkgs.nixlore.dev>
In-Reply-To: <150837.rc799423437@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev> <150837.rc799423437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#discussion_r800046702
X-GitHub-Login: abbradar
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

Good point, fixed. I use `substituteInPlace` call instead because we want `@out@` to point to the package's `$out`.
