From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 16:00:16 +0000
Message-ID: <153072.rc784960929@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r784960929
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,258 @@
> [...]
> +      cp ${nxserver}/NX/etc.static/version /var/lib/nxserver/etc/
> +    fi
> +    if [ ! -f /var/lib/nxserver/etc/usb.db ]; then
> +      cp ${nxserver}/NX/etc.static/usb.db /var/lib/nxserver/etc/
> +    fi
> +    if [ ! -f /var/lib/nxserver/etc/update.cfg ]; then
> +      cp ${nxserver}/NX/etc.static/update.cfg /var/lib/nxserver/etc/
> +    fi

These seem like files we don't want to keep between runs, and should preferably be stored in the RuntimeDirectory, or at least overwritten on start.
