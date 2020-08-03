From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Mon, 03 Aug 2020 07:39:00 +0000
Message-ID: <93654.rc464243811@nixpkgs.nixlore.dev>
In-Reply-To: <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev> <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#discussion_r464243811
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -35,7 +35,26 @@ in
> [...]
> +        ExecPreStart = ''
> +          #!/bin/bash
> +          mkdir -p /var/lib/${StateDirectory}/database/${db_version}
> +          if [ "${db_version}" = "10.6.1" ]; then
> +            cp -r /var/lib/${StateDirectory}/data /var/lib/${StateDirectory}/database/${db_version}/
> +            exit 0
> +          else
> +            versions=$(find /var/lib/${StateDirectory}/database/ -maxdepth 1 -mindepth 1 | sort -r)

Sort might not work as expected here:

```
echo -e "10.8\n10.9\n10.10"|sort -r
10.9
10.8
10.10
```
