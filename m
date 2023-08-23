From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 17:32:28 +0000
Message-ID: <239801.rc1303338070@nixpkgs.nixlore.dev>
In-Reply-To: <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1303338070
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hddfancontrol/default.nix b/pkgs/tools/system/hddfancontrol/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [
> +    python3Packages.python-daemon
> +    hddtemp
> +    hdparm
> +    smartmontools
> +  ];
> +
> +  postInstall = ''

The upstream systemd service has `After=hddtemp.service`[1].  Where is that service from?  It is not on my system.

[1]: https://github.com/desbma/hddfancontrol/blob/ea4e8a113a6b70c8a9299cba31bb7712ec80ca3d/systemd/hddfancontrol.service#L3C7-L3C22
